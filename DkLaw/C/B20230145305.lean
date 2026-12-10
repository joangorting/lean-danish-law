import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20260080729
import DkLaw.D.A20260097629

namespace DkLaw.C.B20230145305
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 4, stk. 4", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20260080729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260080729", "14", 1⟩]
def expectedExtFaults_A20260080729_0 : List ParaFault := []
theorem ext_verified_A20260080729_0 : checkExtParaRefsTo DkLaw.D.A20260080729.law extRefs_A20260080729_0 = expectedExtFaults_A20260080729_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260097629", "15", 1⟩, ⟨"Indledning (hjemmel)", "A20260097629", "2 c", 0⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20230145305
