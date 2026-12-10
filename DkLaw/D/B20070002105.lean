import DkLaw.Basic

namespace DkLaw.D.B20070002105
open DkLaw

def law : Law :=
  ⟨"B20070002105", "/eli/lta/2007/21", "BEKH",
   "Bekendtgørelse om udnævnelse og afskedigelse mv. af tjenestemænd i institutioner under Indenrigs- og Sundhedsministeriet", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 1⟩, ⟨"§ 3", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20070002105
