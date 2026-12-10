import DkLaw.Basic
import DkLaw.D.A20130026930
import DkLaw.D.A20140043329

namespace DkLaw.C.B20130127205
open DkLaw

def extRefs_A20130026930_0 : List ExtParaRef := [⟨"§ 1", "A20130026930", "1", 1⟩, ⟨"§ 2, stk. 1", "A20130026930", "2", 1⟩, ⟨"§ 2, stk. 2", "A20130026930", "2", 4⟩, ⟨"§ 2, stk. 3", "A20130026930", "3", 0⟩, ⟨"§ 4, stk. 2", "A20130026930", "5", 1⟩, ⟨"§ 4, stk. 3", "A20130026930", "5", 2⟩, ⟨"§ 14, stk. 1", "A20130026930", "6", 3⟩, ⟨"§ 14, stk. 1", "A20130026930", "6", 4⟩, ⟨"§ 14, stk. 1", "A20130026930", "6", 5⟩, ⟨"§ 17, stk. 1", "A20130026930", "1", 2⟩, ⟨"§ 17, stk. 2", "A20130026930", "7", 0⟩, ⟨"§ 22, stk. 1", "A20130026930", "8", 0⟩, ⟨"Indledning (hjemmel)", "A20130026930", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20130026930", "5", 3⟩]
def expectedExtFaults_A20130026930_0 : List ParaFault := []
theorem ext_verified_A20130026930_0 : checkExtParaRefsTo DkLaw.D.A20130026930.law extRefs_A20130026930_0 = expectedExtFaults_A20130026930_0 := by decide +kernel

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 19", "A20140043329", "27", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

end DkLaw.C.B20130127205
