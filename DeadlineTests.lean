import Deadline

namespace ItalianProceduralDeadlines

private def weekday : Day := ⟨false, false⟩
private def holiday : Day := ⟨true, false⟩
private def saturday : Day := ⟨false, true⟩
private def festiveSaturday : Day := ⟨true, true⟩
private def confirmed := Scope.forwardOutOfHearing

/-- Motivated by Cass. 20509/2025: festive Friday → Saturday → Sunday → Monday. -/
example : adjust confirmed [holiday, saturday, holiday, weekday] = .ok 3 := rfl
example : adjust confirmed [weekday, holiday] = .ok 0 := rfl
example : adjust confirmed [holiday, weekday] = .ok 1 := rfl
example : adjust confirmed [saturday, holiday, weekday] = .ok 2 := rfl
example : adjust confirmed [festiveSaturday, holiday, weekday] = .ok 2 := rfl
example : adjust confirmed [holiday, saturday, holiday, holiday, weekday] = .ok 4 := rfl
example : adjust confirmed [holiday, saturday, holiday] = .error .calendarExhausted := rfl
example : adjust confirmed [] = .error .calendarExhausted := rfl
example : adjust .unknownOrOutOfScope [weekday] = .error .scopeNotConfirmed := rfl
example : adjust .unknownOrOutOfScope [] = .error .scopeNotConfirmed := rfl

end ItalianProceduralDeadlines
