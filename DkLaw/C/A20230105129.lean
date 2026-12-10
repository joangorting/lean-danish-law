import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20200011629
import DkLaw.D.A20260001329
import DkLaw.D.A20260028529

namespace DkLaw.C.A20230105129
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 27 a, stk. 1", "A20160171530", "3", 1⟩, ⟨"§ 27 a, stk. 2", "A20160171530", "21", 2⟩, ⟨"§ 27 a, stk. 2", "A20160171530", "21", 3⟩, ⟨"§ 27 a, stk. 2", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20200011629_0 : List ExtParaRef := [⟨"§ 19, stk. 1", "A20200011629", "22", 0⟩, ⟨"§ 19, stk. 1", "A20200011629", "23", 0⟩, ⟨"§ 19, stk. 1", "A20200011629", "24", 0⟩]
def expectedExtFaults_A20200011629_0 : List ParaFault := []
theorem ext_verified_A20200011629_0 : checkExtParaRefsTo DkLaw.D.A20200011629.law extRefs_A20200011629_0 = expectedExtFaults_A20200011629_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 25, stk. 6", "A20260001329", "68", 1⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

def extRefs_A20260028529_0 : List ExtParaRef := [⟨"§ 6, stk. 4", "A20260028529", "20", 0⟩, ⟨"§ 7, stk. 1", "A20260028529", "21", 0⟩, ⟨"§ 7, stk. 1", "A20260028529", "23", 0⟩, ⟨"§ 15, stk. 1", "A20260028529", "37", 1⟩]
def expectedExtFaults_A20260028529_0 : List ParaFault := []
theorem ext_verified_A20260028529_0 : checkExtParaRefsTo DkLaw.D.A20260028529.law extRefs_A20260028529_0 = expectedExtFaults_A20260028529_0 := by decide +kernel

end DkLaw.C.A20230105129
