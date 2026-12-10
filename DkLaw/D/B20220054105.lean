import DkLaw.Basic

namespace DkLaw.D.B20220054105
open DkLaw

def law : Law :=
  ⟨"B20220054105", "/eli/lta/2022/541", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om biosikringsforanstaltninger mod aviær influenza for fjerkræ og andre fugle i fangenskab", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220054105
