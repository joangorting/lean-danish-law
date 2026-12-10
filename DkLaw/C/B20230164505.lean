import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20260080829
import DkLaw.D.A20260097629
import DkLaw.D.B20260003605

namespace DkLaw.C.B20230164505
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 6, stk. 4", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20260080829", "77", 1⟩, ⟨"§ 3, stk. 3", "A20260080829", "77", 8⟩, ⟨"§ 3, stk. 3", "A20260080829", "77", 10⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20260097629", "15", 1⟩, ⟨"Indledning (hjemmel)", "A20260097629", "2 c", 0⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

def extRefs_B20260003605_0 : List ExtParaRef := [⟨"§ 3, stk. 6", "B20260003605", "10", 0⟩]
def expectedExtFaults_B20260003605_0 : List ParaFault := []
theorem ext_verified_B20260003605_0 : checkExtParaRefsTo DkLaw.D.B20260003605.law extRefs_B20260003605_0 = expectedExtFaults_B20260003605_0 := by decide +kernel

end DkLaw.C.B20230164505
