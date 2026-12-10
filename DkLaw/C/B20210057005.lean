import DkLaw.Basic
import DkLaw.D.A20210058629
import DkLaw.D.A20240108829
import DkLaw.D.A20240116129
import DkLaw.D.A20240116629

namespace DkLaw.C.B20210057005
open DkLaw

def extRefs_A20210058629_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20210058629", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20210058629", "5 a", 4⟩]
def expectedExtFaults_A20210058629_0 : List ParaFault := []
theorem ext_verified_A20210058629_0 : checkExtParaRefsTo DkLaw.D.A20210058629.law extRefs_A20210058629_0 = expectedExtFaults_A20210058629_0 := by decide +kernel

def extRefs_A20240108829_0 : List ExtParaRef := [⟨"§ 3, stk. 4", "A20240108829", "1", 1⟩, ⟨"§ 4, stk. 9", "A20240108829", "1", 1⟩]
def expectedExtFaults_A20240108829_0 : List ParaFault := []
theorem ext_verified_A20240108829_0 : checkExtParaRefsTo DkLaw.D.A20240108829.law extRefs_A20240108829_0 = expectedExtFaults_A20240108829_0 := by decide +kernel

def extRefs_A20240116129_0 : List ExtParaRef := [⟨"§ 1", "A20240116129", "2", 0⟩]
def expectedExtFaults_A20240116129_0 : List ParaFault := []
theorem ext_verified_A20240116129_0 : checkExtParaRefsTo DkLaw.D.A20240116129.law extRefs_A20240116129_0 = expectedExtFaults_A20240116129_0 := by decide +kernel

def extRefs_A20240116629_0 : List ExtParaRef := [⟨"§ 1", "A20240116629", "2", 0⟩]
def expectedExtFaults_A20240116629_0 : List ParaFault := []
theorem ext_verified_A20240116629_0 : checkExtParaRefsTo DkLaw.D.A20240116629.law extRefs_A20240116629_0 = expectedExtFaults_A20240116629_0 := by decide +kernel

end DkLaw.C.B20210057005
