import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20240005329
import DkLaw.D.A20240114929
import DkLaw.D.A20260001329

namespace DkLaw.C.A20200011629
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 38 a, stk. 1", "A20160171530", "3", 1⟩, ⟨"§ 38 a, stk. 3", "A20160171530", "21", 2⟩, ⟨"§ 38 a, stk. 3", "A20160171530", "21", 3⟩, ⟨"§ 38 a, stk. 3", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20240005329_0 : List ExtParaRef := [⟨"§ 37, stk. 2", "A20240005329", "24", 0⟩, ⟨"§ 40, stk. 3", "A20240005329", "21", 0⟩]
def expectedExtFaults_A20240005329_0 : List ParaFault := []
theorem ext_verified_A20240005329_0 : checkExtParaRefsTo DkLaw.D.A20240005329.law extRefs_A20240005329_0 = expectedExtFaults_A20240005329_0 := by decide +kernel

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20240114929", "13", 0⟩, ⟨"§ 6, stk. 1", "A20240114929", "13 a", 0⟩, ⟨"§ 23, stk. 1", "A20240114929", "13", 0⟩, ⟨"§ 23, stk. 1", "A20240114929", "13 a", 0⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 22, stk. 1", "A20260001329", "60", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

end DkLaw.C.A20200011629
