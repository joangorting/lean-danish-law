import DkLaw.Basic
import DkLaw.D.A20210112229
import DkLaw.D.B20250096005

namespace DkLaw.C.B20100045405
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 2", "A20210112229", "5", 1⟩, ⟨"§ 2", "A20210112229", "5", 2⟩, ⟨"§ 2", "A20210112229", "7", 1⟩, ⟨"§ 4, stk. 1", "A20210112229", "20", 0⟩, ⟨"§ 4, stk. 1", "A20210112229", "5", 0⟩, ⟨"§ 4, stk. 1", "A20210112229", "7", 0⟩, ⟨"§ 4, stk. 1", "A20210112229", "12", 0⟩, ⟨"§ 4, stk. 2", "A20210112229", "5", 2⟩, ⟨"§ 4, stk. 2", "A20210112229", "7", 0⟩, ⟨"§ 4, stk. 3", "A20210112229", "5", 2⟩, ⟨"§ 4, stk. 3", "A20210112229", "7", 0⟩, ⟨"§ 4, stk. 3", "A20210112229", "19", 1⟩, ⟨"§ 5", "A20210112229", "20", 0⟩, ⟨"§ 6, stk. 2", "A20210112229", "9", 0⟩, ⟨"§ 6, stk. 2", "A20210112229", "10", 0⟩, ⟨"§ 7, stk. 1", "A20210112229", "2", 0⟩, ⟨"§ 7, stk. 1", "A20210112229", "4", 0⟩, ⟨"§ 7, stk. 1", "A20210112229", "6", 1⟩, ⟨"§ 7, stk. 1", "A20210112229", "6", 2⟩, ⟨"§ 7, stk. 2", "A20210112229", "21", 0⟩, ⟨"§ 11, stk. 4", "A20210112229", "12", 0⟩, ⟨"§ 14", "A20210112229", "5", 3⟩, ⟨"§ 14", "A20210112229", "8", 2⟩, ⟨"§ 20", "A20210112229", "7", 0⟩, ⟨"§ 20", "A20210112229", "33", 1⟩, ⟨"Indledning (hjemmel)", "A20210112229", "32", 2⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_B20250096005_0 : List ExtParaRef := [⟨"§ 12, stk. 2", "B20250096005", "3", 0⟩]
def expectedExtFaults_B20250096005_0 : List ParaFault := []
theorem ext_verified_B20250096005_0 : checkExtParaRefsTo DkLaw.D.B20250096005.law extRefs_B20250096005_0 = expectedExtFaults_B20250096005_0 := by decide +kernel

end DkLaw.C.B20100045405
