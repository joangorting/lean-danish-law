import DkLaw.Basic
import DkLaw.D.B20150147105
import DkLaw.D.B20200002605

namespace DkLaw.C.B20090002305
open DkLaw

def extRefs_B20150147105_0 : List ExtParaRef := [⟨"§ 2", "B20150147105", "4", 2⟩]
def expectedExtFaults_B20150147105_0 : List ParaFault := []
theorem ext_verified_B20150147105_0 : checkExtParaRefsTo DkLaw.D.B20150147105.law extRefs_B20150147105_0 = expectedExtFaults_B20150147105_0 := by decide +kernel

def extRefs_B20200002605_0 : List ExtParaRef := [⟨"§ 1", "B20200002605", "9", 1⟩, ⟨"§ 1", "B20200002605", "9", 2⟩, ⟨"§ 1", "B20200002605", "9", 5⟩, ⟨"§ 1", "B20200002605", "36", 4⟩, ⟨"§ 1", "B20200002605", "9", 3⟩, ⟨"§ 1", "B20200002605", "25", 0⟩, ⟨"§ 1", "B20200002605", "7", 0⟩, ⟨"§ 1", "B20200002605", "8", 0⟩, ⟨"§ 1", "B20200002605", "17", 0⟩, ⟨"§ 1", "B20200002605", "18", 0⟩]
def expectedExtFaults_B20200002605_0 : List ParaFault := [⟨"§ 1", "B20200002605 § 9, stk. 5", "stk_out_of_range"⟩, ⟨"§ 1", "B20200002605 § 36, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_B20200002605_0 : checkExtParaRefsTo DkLaw.D.B20200002605.law extRefs_B20200002605_0 = expectedExtFaults_B20200002605_0 := by decide +kernel

end DkLaw.C.B20090002305
