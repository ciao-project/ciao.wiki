## Agenda
* roll call (1 minute)
* opens (5 minutes)
* bugs (10 minutes)
 * triage
    * This week's new bugs - https://github.com/01org/ciao/issues?utf8=%E2%9C%93&q=is%3Aissue%20is%3Aopen%20created%3A%3E%3D2016-11-17
 * scrub
    * P1-https://github.com/01org/ciao/issues?q=is%3Aopen+is%3Aissue+label%3Abug+label%3AP1

## Full IRC log
```
kristenc: #startmeeting                                                         
ciaomtgbot: kristenc: Error: A meeting topic is required, e.g., &apos;#startmeeting Infrastructure&apos;
kristenc: #startmeeting weekly meeting                                          
ciaomtgbot: Meeting started Thu Dec  1 17:06:55 2016 UTC.  The chair is kristenc. Information about MeetBot at http://wiki.debian.org/MeetBot.
ciaomtgbot: Useful Commands: #action #agreed #help #info #idea #link #topic.    
ciaomtgbot: The meeting name has been set to &apos;weekly_meeting&apos;         
kristenc: #topic role call                                                      
mrkz: o/                                                                        
jvillalo: 0/                                                                    
rbradford: \o                                                                   
kristenc: o/                                                                    
tcpepper: \0                                                                    
markusry: o/                                                                    
btwarden: o/                                                                    
_erick0zcr: o/                                                                  
albertom: \o/                                                                   
kristenc: why you should never think &quot;I have 2 minutes, I&apos;ll just check something out really quick on the web&quot;
kristenc: I have a hard stop time today of :55 past the hour.                   
kristenc: #topic Opens                                                          
obedmr: o/                                                                      
obedmr: no opens from my side                                                   
mrkz: I guess tcpepper golang1.8 travis topic can be discussed as open?         
kristenc: #topic go 1.8 testing                                                 
kristenc: seems like a good idea to start looking at as long it isn&apos;t a blocker, like tim suggested.
mrkz: yes, would give us some time to fix if something breaks with 1.8 I guess  
kristenc: if there are no objections, should tcpepper change our travis yaml to make it work?
markusry: tip should catch most of the errors, so it&apos;s unlikely we&apos;ll find anything, but it can&apos;t hurt
markusry: The only issue is that it might increase the change of random build failures
markusry: while we still have flaky unit tests                                  
markusry: sorry increase the chance                                             
kristenc: ah - true.                                                            
kristenc: now 3 chances to fail.                                                
kristenc: probability increases.                                                
***tcpepper forgets...can we mark the case as a non-blocker?  or we humans choose to ignore it and merge things that fail there?
rbradford: tip failing is already a blocker                                     
tcpepper: does tip include 1.8?                                                 
kristenc: ok, my inclination is to not do it right now if it adds little value and just increases the odds that our flaky tests will fail.
markusry: Well tip has 1.8 and newer stuff too I guess                          
tcpepper: ah ok then                                                            
rbradford: we should add 1.8 but make tip not a blocker                         
markusry: But we&apos;ll need to add 1.8 sometime anyway                        
markusry: When it&apos;s released, assuming we continue to support 1.7 as well  
rbradford: esp if they&apos;re starting to merge 1.9 stuff in                   
tcpepper: I have one other open                                                 
markusry: Let&apos;s add it.  We&apos;ll need to add 1.8 in the next few months anyway
markusry: And rbradford is fixing all the flaky tests                           
kristenc: right.                                                                
tcpepper: markusry: is there a way to programmatically mark it as non-blocking? 
markusry: In travis?                                                            
tcpepper: ie: ask travis to attempt running it but ignore failre                
markusry: Yes                                                                   
tcpepper: I was trolling the travis.yml git log but not seeing it               
markusry: But we wouldn&apos;t know there was an issue without looking at the logs
kristenc: I sort of like having it block.                                       
tcpepper: ok so just plain add it, fix things as needed, optionally merging some things that break in 1.8 in the near term depending on the specific issue?
kristenc: we&apos;ve yet to encounter an issue really where tip was so severely wrong we couldn&apos;t make progress.
markusry: kristenc: I&apos;ve only seen this once, when golint wasn&apos;t working on tip
kristenc: yeah - let&apos;s just see if we wind up having problems and deal with them on a case by case basis.
kristenc: markusry, and that got addressed fairly quickly, right?               
kristenc: well - at least we worked around it.                                  
markusry: actually, I don&apos;t know.  I disabled golint on tip and it&apos;s still disabled
markusry: I should really re-enable it                                          
kristenc: yes - I was just about to add that that workaround was still in place.
markusry: I&apos;ll enter a bug.                                                
markusry: There&apos;s something else I want to fix in travis as well           
kristenc: ok. so are well all agreed then?                                      
tcpepper: markusry: ifyou're going to be in there, I'll let you add 1.8 instead of me doing it as kristenc suggested originally
markusry: tcpepper: Okay, will do                                               
kristenc: ok.                                                                   
kristenc: #action markusry to add go 1.8 checking to travis                     
kristenc: next topic?                                                           
tcpepper: I have one other open                                                 
tcpepper: have ya'll seen the failure here: https://travis-ci.org/tpepper/ciao/jobs/180459363   came up in my daily rebasing and is a new one to me.
albertom: oh so its not only me :P                                              
kristenc: tcpepper, no, I&apos;ve not. Is it intermittant?                      
***albertom has the same issue                                                  
tcpepper: so far 2 for 2                                                        
kristenc: did it just start today?                                              
tcpepper: yes                                                                   
albertom: https://travis-ci.org/albertomurillo/ciao/jobs/180456773              
kristenc: ok - something changed in the container no doubt.                     
kristenc: dns.start failed d.Start failed d.launch failed exec: \&quot;dnsmasq\&quot;: executable file not found in $PATH
kristenc: implies that dnsmasq is not present.                                  
tcpepper: yep                                                                   
tcpepper: which implies it's now removed from the base image travis uses?       
kristenc: maybe do a test on a fork to see if explicitly getting dnsmasq fixes the problem.
kristenc: I would guess that to be the case.                                    
tcpepper: is there a travis native way to add something?  or do you just apt-get install it?
mcastelino: tcpepper, to install software?                                      
tcpepper: yes                                                                   
kristenc: mcastelino, it seems that dnsmasq has disappeared.                    
mcastelino: huh?... wow                                                         
rbradford: weird, yes                                                           
kristenc: mcastelino, https://travis-ci.org/tpepper/ciao/jobs/180459363         
rbradford: my builds have (in the last few minutes) started to fail             
rbradford: for the same reason                                                  
tcpepper: ok their docu says to just before_install: - sudo apt-get install pkg 
tcpepper: i'll pr a quick change                                                
kristenc: ok.                                                                   
mcastelino: did they switch us to the container based image?                    
kristenc: no idea.                                                              
kristenc: next open? or shall we do bug triage?                                 
rbradford: i have an open                                                       
jvillalo: I have a questoin                                                     
kristenc: ok, rbradford wins - what is your open.                               
markusry: The version of Ubuntu used seems to have changed since this morning   
markusry: We&apos;ve gone from Ubuntu 14.04.4 to  LTS Ubuntu 14.04.5 LTS        
rbradford: currently we want the owners of files to approve a PR that touches their files. i&apos;ve got a bot under development that will automatically mention the users on the PR so they know that their feedback is expected
tcpepper: nice                                                                  
rbradford: and it will allow the gatekeeper to know if they&apos;re waiting for anyone.
kristenc: rbradford, cool! sounds useful.
markusry: Actually, on that topic, I think we should remove sameo as owner of components for the time being
kristenc: markusry, yes - a good idea.                                          
markusry: I already mentioned this to sameo                                     
mcastelino: rbradford, so file based auto add of mention?                       
***sameo feels sad...                                                           
kristenc: sameo, believe me, we are sad too.                                    
rbradford: mcastelino, yes, i&apos;ll move the wiki owners page to a file in git
albertom: hey thats a good idea!                                                
mcastelino: that is nice... today unless there is a explicit @xyz  we do not know
markusry: sameo: You could become the owner of qemu                             
markusry: I mean ciao&apos;s qemu package                                       
sameo: markusry: Sounds good to me.                                             
albertom: ansible repo has a bot that does cool stuff too like auto tagging the issues and pinging the owner every once in a while so he doesnt foget the issue
tcpepper: I'm willing to take ciao-cli and payloads. I nominate wdouglas for ciao-cert.
markusry: any changes we make to this will affect cc so you&apos;ll need to review them anyway
kristenc: #topic maintainer bot                                                 
kristenc: #info rbradford has written a bot to mention maintainers who need to review PRs
tcpepper: fyi: added dnsmasq still has trouble https://travis-ci.org/tpepper/ciao/jobs/180466435
kristenc: #action rbradford to add maintainers file to git                      
kristenc: #action sameo to be removed as owner of everything but qemu           
kristenc: anything I missed?                                                    
sameo: kristenc: Who&apos;s taking over ssntp ?                                 
kristenc: tbd?                                                                  
kristenc: we don&apos;t have to find owners for everything.                     
kristenc: the gatekeeper will be reviewing in any case.                         
kristenc: why not wait till it becomes obvious who&apos;s been poking around there.
mcastelino: SSNTP has not changed in a while.. so maybe sameo can still ACK/NACK :)
wdouglas: Hrms                                                                  
markusry: kristenc: The merging guidelines say that a review from an owner is needed to merge a patch
kristenc: markusry, presumably, that&apos;s only if there is an owner.          
kristenc: in the event of no owner, the gatekeeper reviews.                     
kristenc: (which they do anyway)                                                
markusry: Okay, sounds okay to me                                               
sameo: mcastelino: I&apos;m ok with that.                                       
kristenc: things that don&apos;t change much or have trivial changes probably don&apos;t need dedicated owners.
kristenc: ok, jvillalo you had a question.                                      
jvillalo: right                                                                 
jvillalo: Regarding the external api impl. This one is only available through the new api mechanism right?
jvillalo: So just to confirm the workflow, we&apos;ll need to 1. get resources, 2. find external api within the list of resources that webui needs to handle. 3. make requests to api
jvillalo: find the external IP endpoint I mean (step 2)                         
kristenc: jvillalo, the external IP api?                                        
jvillalo: endpoint list                                                         
kristenc: jvillalo, I tried to implement this the way I thought might be good in ciao-cli
jvillalo: so the ones for listing ips, handling pools, etc..                    
kristenc: I tried to utilize the discovery mechanism                            
kristenc: (the links)                                                           
kristenc: to not hardcode the paths.                                            
kristenc: so - if you take a look at that code, you&apos;ll see that I start at / or /{tenant_id} for not privileged user.
kristenc: it lists the resources you have.                                      
kristenc: I look for either pools or external-ips, and use the href to go from there.
kristenc: does that answer your question?                                       
jvillalo: excellent, I&apos;ll check both the / and /{tenant)id} nad cli code as well
jvillalo: yes it does, thanks a lot :)                                          
kristenc: jvillalo, for the versioning, you have a choice of asking for an explicit version (via content-type)
kristenc: or asking for just plain old json.                                    
kristenc: if you ask for json, you&apos;ll always get the oldest version of the resource.
kristenc: which at the moment is the same as the newest version :)              
jvillalo: sounds good, thanks                                                   
kristenc: jvillalo, albertom had a good question about the keystone catalog and the new ciao http api port.
kristenc: should we add a catalog entry there to help discover the service? or would you even use it? it&apos;s not an openstack service, so this would not be for compatibility at all, just if you think it would be a good idea for consumers.
albertom: do i ?                                                                
jvillalo: oh, sorry I wasn&apos;t aware of that question, pelase shoot          
kristenc: jvillalo, do you use the keystone catalog?                            
jvillalo: yes                                                                   
jvillalo: I do                                                                  
kristenc: jvillalo, should we add the new ciao http api to it?                  
kristenc: and what should we call it :).                                        
jvillalo: Let me see if I understand correctly, so ciao controller&apos;s catalog would list keystone endpoints(including keystone&apos;s catalog)?
albertom: are we using openstack api for floating ips? or have we gone in other direction by now?
jvillalo: is that correct?                                                      
kristenc: jvillalo, no.                                                         
kristenc: jvillalo, you know how you can go ask keystone where all the ports are for various services (image, cinder, nova)?
kristenc: we were wondering if we should similarly add one for the new ciao http api and call it some service name.
mcastelino: albertom, we are not using the openstack API&apos;s or the openstack flow for floating_ips... the verify.sh script will give you a good idea of the flow as it stands today
kristenc: we are not doing &quot;floating ips&quot; :).                         
albertom: oh external ips right :P                                              
albertom: i&apos;ll check                                                       
jvillalo: Oh I see, sorry I think I miss-understood the question, so here is what happens, what we do ask keystone is the list of the tenants/projects only, and that helps me know how to call other endpoints because it&apos;s the only way I know the tenant/projects ids
jvillalo: that&apos;s the only we heavily rely on                               
jvillalo: today.                                                                
kristenc: jvillalo, ok - so you don&apos;t use it for service discovery.        
jvillalo: Not right now, no.                                                    
kristenc: well - I&apos;m not adding it if no one will use it. we can add it later if we decide it&apos;s a good idea.
jvillalo: Now, my opinion is                                                    
jvillalo: we won&apos;t need it until&apos;s services number grow higher        
jvillalo: so we started only with keystone and compute api at the begining on the year, effort to implement discovery of only 2 services wan&apos;t worth it yet
kristenc: how do you know which port to go to if it&apos;s configurable?        
tcpepper: kristenc: don't forget your hard stop                                 
jvillalo: We don&apos;t discover it today. So we don&apos;t we rely on default ports
kristenc: yes, thank you. well sorry, unfortunately I need to leave now. we did zero bug triage, let&apos;s try to get that out the way another time.
jvillalo: unless we know it&apos;s production environment                       
kristenc: #endmeeting                                                           
ciaomtgbot: Meeting ended Thu Dec  1 17:56:28 2016 UTC.  Information about MeetBot at http://wiki.debian.org/MeetBot . (v 0.1.4)
ciaomtgbot: Minutes:        ciao-project/2016/ciao-project.2016-12-01-17.06.html
ciaomtgbot: Minutes (text): ciao-project/2016/ciao-project.2016-12-01-17.06.txt 
ciaomtgbot: Log:            ciao-project/2016/ciao-project.2016-12-01-17.06.log.html
```