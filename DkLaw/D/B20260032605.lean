import DkLaw.Basic

namespace DkLaw.D.B20260032605
open DkLaw

def law : Law :=
  ⟨"B20260032605", "/eli/lta/2026/326", "BEKH",
   "Bekendtgørelse om sundhedsfaglig rådgivning til brug for sagsbehandlingen i sager om sygedagpenge, kontanthjælp m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260032605
