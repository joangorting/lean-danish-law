import DkLaw.Basic

namespace DkLaw.D.B20030061305
open DkLaw

def law : Law :=
  ⟨"B20030061305", "/eli/lta/2003/613", "BEKH",
   "Bekendtgørelse om henlæggelse af visse beføjelser til Erhvervs- og Boligstyrelsen", "Delegationsbekendtgørelsen",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030061305
