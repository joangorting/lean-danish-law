import DkLaw.Basic
import DkLaw.D.A20240091629
import DkLaw.D.A20260068129
import DkLaw.D.A20260097629

namespace DkLaw.C.B20260113005
open DkLaw

def extRefs_A20240091629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240091629", "3", 4⟩]
def expectedExtFaults_A20240091629_0 : List ParaFault := []
theorem ext_verified_A20240091629_0 : checkExtParaRefsTo DkLaw.D.A20240091629.law extRefs_A20240091629_0 = expectedExtFaults_A20240091629_0 := by decide +kernel

def extRefs_A20260068129_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260068129", "7 a", 0⟩]
def expectedExtFaults_A20260068129_0 : List ParaFault := []
theorem ext_verified_A20260068129_0 : checkExtParaRefsTo DkLaw.D.A20260068129.law extRefs_A20260068129_0 = expectedExtFaults_A20260068129_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260097629", "15", 0⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20260113005
