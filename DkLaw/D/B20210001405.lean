import DkLaw.Basic

namespace DkLaw.D.B20210001405
open DkLaw

def law : Law :=
  ⟨"B20210001405", "/eli/lta/2021/14", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om kompetenceforholdet mellem bestyrelsen for en institution for forberedende grunduddannelse og en produktionsskole ved visse økonomiske dispositioner", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210001405
