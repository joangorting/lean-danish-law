import DkLaw.Basic

namespace DkLaw.D.B20090028005
open DkLaw

def law : Law :=
  ⟨"B20090028005", "/eli/lta/2009/280", "BEKH",
   "Bekendtgørelse om henlæggelse af beføjelser efter lov om statstilskud til renoverings- og bygningsarbejder og energibesparende materialer i helårsboliger til Erhvervs- og Byggestyrelsen", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090028005
