import DkLaw.Basic

namespace DkLaw.D.B20200173905
open DkLaw

def law : Law :=
  ⟨"B20200173905", "/eli/lta/2020/1739", "BEKH",
   "Bekendtgørelse om normalvedtægt for ejerforeninger etableret ved salg efter kapitel 5 a i lov om almene boliger m.v. eller etablering af nye tagboliger omfattende almene afdelinger", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200173905
