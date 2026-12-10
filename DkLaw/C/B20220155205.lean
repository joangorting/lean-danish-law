import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20220070030
import DkLaw.D.A20250104629

namespace DkLaw.C.B20220155205
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 23, stk. 1", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20220070030_0 : List ExtParaRef := [⟨"§ 20, stk. 1", "A20220070030", "10", 0⟩]
def expectedExtFaults_A20220070030_0 : List ParaFault := []
theorem ext_verified_A20220070030_0 : checkExtParaRefsTo DkLaw.D.A20220070030.law extRefs_A20220070030_0 = expectedExtFaults_A20220070030_0 := by decide +kernel

def extRefs_A20250104629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250104629", "12 e", 1⟩, ⟨"§ 1, stk. 2", "A20250104629", "12 e", 1⟩, ⟨"§ 4, stk. 2", "A20250104629", "12 e", 5⟩, ⟨"§ 6, stk. 1", "A20250104629", "12 e", 5⟩, ⟨"§ 6, stk. 3", "A20250104629", "12 e", 5⟩, ⟨"§ 7, stk. 1", "A20250104629", "12 e", 5⟩, ⟨"§ 9", "A20250104629", "12 e", 5⟩, ⟨"§ 13, stk. 1", "A20250104629", "12 e", 7⟩, ⟨"§ 13, stk. 2", "A20250104629", "12 e", 7⟩, ⟨"§ 14, stk. 1", "A20250104629", "12 e", 7⟩, ⟨"§ 15", "A20250104629", "12 e", 7⟩, ⟨"§ 27", "A20250104629", "12 f", 1⟩, ⟨"§ 30, stk. 3", "A20250104629", "12 e", 1⟩, ⟨"§ 32, stk. 1", "A20250104629", "23 a", 0⟩, ⟨"§ 32, stk. 3", "A20250104629", "12 e", 9⟩, ⟨"§ 33, stk. 1", "A20250104629", "12 f", 1⟩, ⟨"Indledning (hjemmel)", "A20250104629", "12 e", 11⟩, ⟨"Indledning (hjemmel)", "A20250104629", "12 f", 3⟩]
def expectedExtFaults_A20250104629_0 : List ParaFault := []
theorem ext_verified_A20250104629_0 : checkExtParaRefsTo DkLaw.D.A20250104629.law extRefs_A20250104629_0 = expectedExtFaults_A20250104629_0 := by decide +kernel

end DkLaw.C.B20220155205
