@check_pr_5042
Feature: Check that PR 5042 does not regress

	Scenario: An abandoned load does not replace the new route
		Given I see the app
		And I can access regression test 5042
		When I select the link nowhere
		And I wait 200ms
		And I select the link slow
		And I select the link static
		And I wait 1500ms
		Then I see result has the text static

	Scenario: The first load does not replace a later fallback
		Given I see the app
		And I can access regression test 5042
		When I select the link slow
		And I wait 200ms
		And I select the link nowhere
		And I wait 1500ms
		Then I see result has the text not found

	Scenario: A layout that is still loading shows its new child
		Given I see the app
		And I can access regression test 5042
		When I select the link static
		And I wait 200ms
		And I select the link slow
		And I select the link slow child
		And I wait 1500ms
		Then I see result has the text child

	Scenario: A layout left while its child loads is not shown
		Given I see the app
		And I can access regression test 5042
		When I select the link static
		And I wait 200ms
		And I select the link sync slow
		And I select the link slow
		And I wait 300ms
		Then I see result has the text static
		When I wait 1500ms
		Then I see result has the text slow
