import DkLaw.Basic

namespace DkLaw.D.B20230139305
open DkLaw

def law : Law :=
  ⟨"B20230139305", "/eli/lta/2023/1393", "BEKH",
   "Bekendtgørelse om straffebestemmelser for overtrædelse af Kommissionens gennemførelsesforordning om den tekniske specifikation for interoperabilitet gældende for delsystemet Drift og trafikstyring i j", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 2", "1", 0⟩, ⟨"§ 3, stk. 2", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230139305
