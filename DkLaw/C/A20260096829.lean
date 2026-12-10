import DkLaw.Basic
import DkLaw.D.A20230033929
import DkLaw.D.A20230070329
import DkLaw.D.A20260089629

namespace DkLaw.C.A20260096829
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 9, stk. 3", "A20230033929", "39", 1⟩, ⟨"§ 9, stk. 3", "A20230033929", "39 a", 0⟩, ⟨"§ 9, stk. 3", "A20230033929", "39 b", 0⟩, ⟨"§ 15, stk. 2", "A20230033929", "39", 1⟩, ⟨"§ 15, stk. 3", "A20230033929", "39", 1⟩, ⟨"§ 21, stk. 1", "A20230033929", "39 a", 0⟩, ⟨"§ 21, stk. 1", "A20230033929", "39 b", 0⟩, ⟨"§ 21, stk. 2", "A20230033929", "39 a", 0⟩, ⟨"§ 21, stk. 2", "A20230033929", "39 b", 0⟩, ⟨"§ 45, stk. 2", "A20230033929", "39", 1⟩, ⟨"§ 59, stk. 2", "A20230033929", "39", 1⟩, ⟨"§ 59, stk. 5", "A20230033929", "39", 1⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

def extRefs_A20230070329_0 : List ExtParaRef := [⟨"§ 19, stk. 1", "A20230070329", "11", 1⟩, ⟨"§ 21, stk. 1", "A20230070329", "38", 1⟩, ⟨"§ 21, stk. 2", "A20230070329", "38", 1⟩, ⟨"§ 22", "A20230070329", "47", 0⟩, ⟨"§ 36, stk. 1", "A20230070329", "61 a", 0⟩]
def expectedExtFaults_A20230070329_0 : List ParaFault := []
theorem ext_verified_A20230070329_0 : checkExtParaRefsTo DkLaw.D.A20230070329.law extRefs_A20230070329_0 = expectedExtFaults_A20230070329_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 9, stk. 7", "A20260089629", "78", 3⟩, ⟨"§ 56, stk. 2", "A20260089629", "157", 1⟩, ⟨"§ 56, stk. 3", "A20260089629", "199", 1⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := [⟨"§ 56, stk. 2", "A20260089629 § 157", "repealed_para"⟩]
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.A20260096829
