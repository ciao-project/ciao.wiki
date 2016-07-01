## Agenda
* opens (5 minutes)
* bugs (10 minutes): pre-seed a list of new or priority up/down candidates into the agenda for meeting focus
 * prioritize
    * P1-None
    * P2
      * https://github.com/01org/ciao/issues/267
      * https://github.com/01org/ciao/issues/98
      * https://github.com/01org/ciao/issues/17
      * https://github.com/01org/ciao/issues/16
    * P3-https://github.com/01org/ciao/issues?q=is%3Aopen+is%3Aissue+label%3Abug+label%3AP3
 * scrub
 * update/assign
* OpenStack Big Tent: to apply or not to apply?  Happenings in June regarding the golang in OpenStack tend to preclude us at this point as an official project.  The door is open to be an non-official project though still.  Weigh the merits of striving to remain close to OpenStack versus letting ourselves be pushed away.



## Minutes
meeting bot had an issue...need to have somebody copy/paste their irc client's logs here

### Meeting summary

* Opens
  * Salavador will be able to join ciao again for 50% of his time from next week
    * ACTION Salvador will work on integrating existing BAT tests into the Single Machine Setup
    * tcpepper provides link to [testutil's readme ](https://github.com/01org/ciao/blob/master/testutil/README.md])
    * ACTION: fuentess to work on integrating single machine tests into travis  
    * ACTION: fuentess to open github issues for two tasks
    * We need to integrate single machine with BAT and then get single machine workingon travis
    * obedmr_ will provide support to fuentess on dnsmasq
  * leoswaldo has prioritized the [list of rally tasks](http://paste.openstack.org/show/523834/)
    * tests can be skipped in rally
    * There are two interesting rally tests that we need to disable for now
      * resize-server and boot-and-migrate
    * it would be nice to have these tests
    * AGREED: resize is out of scope for now.  Not clear how much it is needed
    * ACTION: Whole team.  Come up with a migration plan, which includes evacuation
    * CNCI is not currently migrateable
  * obedmr_ is working on docker containers for ciao
    * AGREED: that this is a good idea
    * ACTION: obedmr_ to send his plan for dockerizing ciao
* Bugs
  * [P2 bugs](https://github.com/01org/ciao/issues?q=is%3Aopen+is%3Aissue+label%3Abuglabel%3AP2)
