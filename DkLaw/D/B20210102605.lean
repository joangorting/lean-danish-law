import DkLaw.Basic

namespace DkLaw.D.B20210102605
open DkLaw

def law : Law :=
  ⟨"B20210102605", "/eli/lta/2021/1026", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om forbud mod samling af fjerkræ og andre fugle i fangenskab og bekendtgørelse om særlige forebyggende foranstaltninger mod aviær influenza for fjerkræ og", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210102605
