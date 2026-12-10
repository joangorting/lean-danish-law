import DkLaw.Basic

namespace DkLaw.D.B20200139105
open DkLaw

def law : Law :=
  ⟨"B20200139105", "/eli/lta/2020/1391", "BEKH",
   "Bekendtgørelse om delegation af social- og indenrigsministerens beføjelser efter akt nr. 318 af 24. september 2020 om udmøntning af kompensationspulje til understøttelse af civilsamfundet", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200139105
