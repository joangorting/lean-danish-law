import DkLaw.Basic
import DkLaw.D.A20240015229
import DkLaw.D.A20260064129
import DkLaw.D.A20260068029
import DkLaw.D.A20260097629

namespace DkLaw.C.A20040104729
open DkLaw

def extRefs_A20240015229_0 : List ExtParaRef := [⟨"§ 18 a, stk. 2", "A20240015229", "9", 0⟩]
def expectedExtFaults_A20240015229_0 : List ParaFault := []
theorem ext_verified_A20240015229_0 : checkExtParaRefsTo DkLaw.D.A20240015229.law extRefs_A20240015229_0 = expectedExtFaults_A20240015229_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 27, stk. 4", "A20260064129", "26", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 27, stk. 4", "A20260064129 § 26", "missing_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 37, stk. 2", "A20260068029", "11", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 30 a, stk. 1", "A20260097629", "2 a", 0⟩, ⟨"§ 30 a, stk. 1", "A20260097629", "4 a", 0⟩, ⟨"§ 30 a, stk. 2", "A20260097629", "15", 0⟩, ⟨"§ 30 b, stk. 8", "A20260097629", "15", 1⟩, ⟨"§ 30 b, stk. 13", "A20260097629", "28", 0⟩, ⟨"§ 30 c, stk. 4", "A20260097629", "17", 2⟩, ⟨"§ 30 c, stk. 4", "A20260097629", "17", 3⟩, ⟨"§ 30 c, stk. 4", "A20260097629", "17", 4⟩, ⟨"§ 30 c, stk. 4", "A20260097629", "17", 5⟩, ⟨"§ 30 c, stk. 4", "A20260097629", "17", 7⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := [⟨"§ 30 a, stk. 1", "A20260097629 § 4 a", "missing_para"⟩]
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.A20040104729
