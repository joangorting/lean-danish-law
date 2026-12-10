import DkLaw.Basic
import DkLaw.D.A20240015229
import DkLaw.D.A20260080829
import DkLaw.D.B20230180705
import DkLaw.D.B20260003905

namespace DkLaw.C.B20260003005
open DkLaw

def extRefs_A20240015229_0 : List ExtParaRef := [⟨"§ 9, stk. 3", "A20240015229", "10", 0⟩, ⟨"§ 9, stk. 3", "A20240015229", "9", 2⟩, ⟨"§ 11, stk. 1", "A20240015229", "3", 0⟩, ⟨"§ 11, stk. 2", "A20240015229", "25", 0⟩, ⟨"§ 11, stk. 2", "A20240015229", "26", 3⟩]
def expectedExtFaults_A20240015229_0 : List ParaFault := []
theorem ext_verified_A20240015229_0 : checkExtParaRefsTo DkLaw.D.A20240015229.law extRefs_A20240015229_0 = expectedExtFaults_A20240015229_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 5, stk. 3", "A20260080829", "48", 5⟩, ⟨"§ 5, stk. 3", "A20260080829", "47", 0⟩, ⟨"§ 5, stk. 3", "A20260080829", "70", 0⟩, ⟨"§ 5, stk. 5", "A20260080829", "49", 5⟩, ⟨"§ 8, stk. 1", "A20260080829", "62", 0⟩, ⟨"§ 8, stk. 1", "A20260080829", "62 a", 0⟩, ⟨"§ 8, stk. 3", "A20260080829", "61", 0⟩, ⟨"§ 9, stk. 1", "A20260080829", "62", 0⟩, ⟨"§ 14", "A20260080829", "60", 0⟩, ⟨"§ 14", "A20260080829", "73", 2⟩, ⟨"§ 16", "A20260080829", "52 e", 0⟩, ⟨"Indledning (hjemmel)", "A20260080829", "75 h", 10⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_B20230180705_0 : List ExtParaRef := [⟨"§ 16", "B20230180705", "5", 0⟩]
def expectedExtFaults_B20230180705_0 : List ParaFault := []
theorem ext_verified_B20230180705_0 : checkExtParaRefsTo DkLaw.D.B20230180705.law extRefs_B20230180705_0 = expectedExtFaults_B20230180705_0 := by decide +kernel

def extRefs_B20260003905_0 : List ExtParaRef := [⟨"§ 14", "B20260003905", "5", 0⟩]
def expectedExtFaults_B20260003905_0 : List ParaFault := []
theorem ext_verified_B20260003905_0 : checkExtParaRefsTo DkLaw.D.B20260003905.law extRefs_B20260003905_0 = expectedExtFaults_B20260003905_0 := by decide +kernel

end DkLaw.C.B20260003005
