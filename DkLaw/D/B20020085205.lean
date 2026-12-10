import DkLaw.Basic

namespace DkLaw.D.B20020085205
open DkLaw

def law : Law :=
  ⟨"B20020085205", "/eli/lta/2002/852", "BEKH",
   "Bekendtgørelse om tvangsbehandling af visse indsatte i Anstalten ved Herstedvester (tvangsbehandlingsbekendtgørelsen)", "Tvangsbehandlingsbekendtgørelsen",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020085205
