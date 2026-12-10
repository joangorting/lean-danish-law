import DkLaw.Basic

namespace DkLaw.D.B20050144405
open DkLaw

def law : Law :=
  ⟨"B20050144405", "/eli/lta/2005/1444", "BEKH",
   "Bekendtgørelse om afgiftssatsen for afgiftsåret 2006 - rentefordel ved penge- og realkreditinstitutters hensættelser", "Afgiftsbekendtgørelsen",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050144405
