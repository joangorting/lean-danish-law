import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20250129429
import DkLaw.D.A20260068029
import DkLaw.D.A20260097029

namespace DkLaw.C.B20210048605
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 20", "A20140043329", "27", 0⟩, ⟨"§ 21, stk. 1", "A20140043329", "3", 0⟩, ⟨"§ 21, stk. 1", "A20140043329", "6", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 20", "A20250129429", "152", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260068029", "35", 0⟩, ⟨"§ 1, stk. 1", "A20260068029", "39", 0⟩, ⟨"§ 2, stk. 3", "A20260068029", "59 a", 2⟩, ⟨"§ 2, stk. 3", "A20260068029", "59 b", 9⟩, ⟨"§ 2, stk. 4", "A20260068029", "59 a", 3⟩, ⟨"§ 2, stk. 4", "A20260068029", "59 b", 9⟩, ⟨"§ 2, stk. 4", "A20260068029", "59 d", 6⟩, ⟨"§ 2, stk. 5", "A20260068029", "59 a", 4⟩, ⟨"§ 2, stk. 5", "A20260068029", "59 a", 5⟩, ⟨"§ 2, stk. 5", "A20260068029", "59 b", 4⟩, ⟨"§ 2, stk. 5", "A20260068029", "59 b", 5⟩, ⟨"§ 2, stk. 5", "A20260068029", "59 b", 6⟩, ⟨"§ 2, stk. 5", "A20260068029", "59 b", 7⟩, ⟨"§ 2, stk. 5", "A20260068029", "59 b", 8⟩, ⟨"§ 2, stk. 5", "A20260068029", "59 b", 9⟩, ⟨"§ 9, stk. 4", "A20260068029", "59 a", 0⟩, ⟨"§ 11, stk. 2", "A20260068029", "59 a", 4⟩, ⟨"§ 11, stk. 2", "A20260068029", "59 a", 5⟩, ⟨"§ 11, stk. 2", "A20260068029", "59 b", 4⟩, ⟨"§ 11, stk. 2", "A20260068029", "59 b", 5⟩, ⟨"§ 11, stk. 2", "A20260068029", "59 b", 6⟩, ⟨"§ 11, stk. 2", "A20260068029", "59 b", 7⟩, ⟨"§ 11, stk. 2", "A20260068029", "59 b", 8⟩, ⟨"§ 11, stk. 2", "A20260068029", "59 b", 9⟩, ⟨"§ 11, stk. 2", "A20260068029", "59 b", 10⟩, ⟨"§ 11, stk. 4", "A20260068029", "59 a", 0⟩, ⟨"§ 13, stk. 4", "A20260068029", "59 a", 4⟩, ⟨"§ 13, stk. 4", "A20260068029", "59 a", 5⟩, ⟨"§ 13, stk. 4", "A20260068029", "59 b", 4⟩, ⟨"§ 13, stk. 4", "A20260068029", "59 b", 5⟩, ⟨"§ 13, stk. 4", "A20260068029", "59 b", 6⟩, ⟨"§ 13, stk. 4", "A20260068029", "59 b", 7⟩, ⟨"§ 13, stk. 4", "A20260068029", "59 b", 8⟩, ⟨"§ 13, stk. 4", "A20260068029", "59 b", 9⟩, ⟨"§ 13, stk. 4", "A20260068029", "59 b", 10⟩, ⟨"§ 16", "A20260068029", "68", 1⟩, ⟨"§ 17, stk. 2", "A20260068029", "50", 4⟩, ⟨"§ 17, stk. 2", "A20260068029", "59 a", 6⟩, ⟨"§ 17, stk. 2", "A20260068029", "59 b", 10⟩, ⟨"§ 17, stk. 3", "A20260068029", "57", 0⟩, ⟨"Indledning (hjemmel)", "A20260068029", "59 e", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := [⟨"§ 1, stk. 1", "A20260068029 § 35", "repealed_para"⟩, ⟨"§ 1, stk. 1", "A20260068029 § 39", "missing_para"⟩]
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260097029", "43 a", 0⟩, ⟨"§ 1, stk. 1", "A20260097029", "44", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.B20210048605
