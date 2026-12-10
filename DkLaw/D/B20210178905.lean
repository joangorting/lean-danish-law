import DkLaw.Basic

namespace DkLaw.D.B20210178905
open DkLaw

def law : Law :=
  ⟨"B20210178905", "/eli/lta/2021/1789", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om fortsat delvis suspension af tilbud om danskuddannelse til voksne udlændinge m.fl. i forbindelse med håndtering af Coronavirussygdom 2019 (COVID-19)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210178905
