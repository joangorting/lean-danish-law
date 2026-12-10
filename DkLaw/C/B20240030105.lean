import DkLaw.Basic
import DkLaw.D.A20240091629
import DkLaw.D.A20250129429
import DkLaw.D.A20260068129
import DkLaw.D.A20260097629

namespace DkLaw.C.B20240030105
open DkLaw

def extRefs_A20240091629_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20240091629", "3", 2⟩, ⟨"§ 7, stk. 1", "A20240091629", "5", 2⟩, ⟨"§ 15, stk. 1", "A20240091629", "2", 1⟩, ⟨"§ 18, stk. 1", "A20240091629", "4", 4⟩, ⟨"§ 19, stk. 1", "A20240091629", "4", 1⟩, ⟨"§ 19, stk. 1", "A20240091629", "4", 2⟩]
def expectedExtFaults_A20240091629_0 : List ParaFault := []
theorem ext_verified_A20240091629_0 : checkExtParaRefsTo DkLaw.D.A20240091629.law extRefs_A20240091629_0 = expectedExtFaults_A20240091629_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 14, stk. 1", "A20250129429", "152", 0⟩, ⟨"§ 14, stk. 1", "A20250129429", "9", 2⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260068129_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20260068129", "7 a", 0⟩]
def expectedExtFaults_A20260068129_0 : List ParaFault := []
theorem ext_verified_A20260068129_0 : checkExtParaRefsTo DkLaw.D.A20260068129.law extRefs_A20260068129_0 = expectedExtFaults_A20260068129_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260097629", "15", 1⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20240030105
