import DkLaw.Basic
import DkLaw.D.A20210112229
import DkLaw.D.A20230033929
import DkLaw.D.A20230068229
import DkLaw.D.A20260089629

namespace DkLaw.C.A20200185330
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20210112229", "5", 1⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 18, stk. 5", "A20230033929", "43 b", 1⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

def extRefs_A20230068229_0 : List ExtParaRef := [⟨"§ 18, stk. 4", "A20230068229", "5 b", 5⟩]
def expectedExtFaults_A20230068229_0 : List ParaFault := []
theorem ext_verified_A20230068229_0 : checkExtParaRefsTo DkLaw.D.A20230068229.law extRefs_A20230068229_0 = expectedExtFaults_A20230068229_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 18, stk. 4", "A20260089629", "202 c", 0⟩, ⟨"§ 18, stk. 5", "A20260089629", "202 c", 0⟩, ⟨"§ 18, stk. 6", "A20260089629", "202 a", 4⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.A20200185330
