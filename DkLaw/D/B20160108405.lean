import DkLaw.Basic

namespace DkLaw.D.B20160108405
open DkLaw

def law : Law :=
  ⟨"B20160108405", "/eli/lta/2016/1084", "BEKH",
   "Bekendtgørelse om henlæggelse af visse beføjelser til Erhvervsstyrelsen efter lov om andelsboligforeninger og andre boligfællesskaber, lov om ejerlejligheder samt lov om leje af erhvervslokaler m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20160108405
