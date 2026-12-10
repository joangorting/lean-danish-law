import DkLaw.Basic

namespace DkLaw.D.B19800010805
open DkLaw

def law : Law :=
  ⟨"B19800010805", "/eli/lta/1980/108", "BEKH",
   "Bekendtgørelse om anvendelse af loven om virksomhedsoverdragelse på lærlingeforhold og erhvervsfaglig grunduddannelse m. v.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19800010805
