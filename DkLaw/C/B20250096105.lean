import DkLaw.Basic
import DkLaw.D.A20210112229
import DkLaw.D.A20210128429
import DkLaw.D.B20250096005

namespace DkLaw.C.B20250096105
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 2", "A20210112229", "5", 1⟩, ⟨"§ 2", "A20210112229", "5", 2⟩, ⟨"§ 2", "A20210112229", "7", 1⟩, ⟨"§ 4, stk. 1", "A20210112229", "20", 0⟩, ⟨"§ 4, stk. 1", "A20210112229", "5", 0⟩, ⟨"§ 4, stk. 1", "A20210112229", "7", 0⟩, ⟨"§ 4, stk. 1", "A20210112229", "12", 0⟩, ⟨"§ 4, stk. 2", "A20210112229", "5", 2⟩, ⟨"§ 4, stk. 2", "A20210112229", "7", 0⟩, ⟨"§ 4, stk. 3", "A20210112229", "5", 2⟩, ⟨"§ 4, stk. 3", "A20210112229", "7", 0⟩, ⟨"§ 4, stk. 3", "A20210112229", "19", 1⟩, ⟨"§ 5", "A20210112229", "20", 0⟩, ⟨"§ 6, stk. 2", "A20210112229", "9", 0⟩, ⟨"§ 6, stk. 2", "A20210112229", "10", 0⟩, ⟨"§ 7, stk. 1", "A20210112229", "2", 0⟩, ⟨"§ 7, stk. 1", "A20210112229", "4", 0⟩, ⟨"§ 7, stk. 1", "A20210112229", "6", 1⟩, ⟨"§ 7, stk. 1", "A20210112229", "6", 2⟩, ⟨"§ 7, stk. 2", "A20210112229", "21", 0⟩, ⟨"§ 15, stk. 4", "A20210112229", "12", 0⟩, ⟨"§ 20, stk. 2", "A20210112229", "5", 3⟩, ⟨"§ 20, stk. 2", "A20210112229", "8", 2⟩, ⟨"§ 27", "A20210112229", "7", 0⟩, ⟨"§ 27", "A20210112229", "33", 1⟩, ⟨"Indledning (hjemmel)", "A20210112229", "23", 1⟩, ⟨"Indledning (hjemmel)", "A20210112229", "23", 2⟩, ⟨"Indledning (hjemmel)", "A20210112229", "32", 2⟩, ⟨"Indledning (hjemmel)", "A20210112229", "51", 3⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 26, stk. 1", "A20210128429", "3", 0⟩, ⟨"§ 26, stk. 1", "A20210128429", "4", 0⟩, ⟨"§ 26, stk. 1", "A20210128429", "4 a", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_B20250096005_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "B20250096005", "42", 0⟩, ⟨"§ 6, stk. 1", "B20250096005", "43", 0⟩, ⟨"§ 16, stk. 2", "B20250096005", "3", 0⟩, ⟨"§ 18, stk. 2", "B20250096005", "3", 0⟩]
def expectedExtFaults_B20250096005_0 : List ParaFault := []
theorem ext_verified_B20250096005_0 : checkExtParaRefsTo DkLaw.D.B20250096005.law extRefs_B20250096005_0 = expectedExtFaults_B20250096005_0 := by decide +kernel

end DkLaw.C.B20250096105
