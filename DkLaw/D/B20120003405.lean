import DkLaw.Basic

namespace DkLaw.D.B20120003405
open DkLaw

def law : Law :=
  ⟨"B20120003405", "/eli/lta/2012/34", "BEKH",
   "Bekendtgørelse om grænseoverskridende overførsel af genetisk modificerede organismer (Cartagena-protokollen om biosikkerhed) og om sporbarhed og mærkning af genetisk modificerede organismer", "Cartagenabekendtgørelsen",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20120003405
