import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20260064129
import DkLaw.D.A20260084229

namespace DkLaw.C.B20260058805
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20140043329", "1", 3⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 2", "A20260064129", "114", 0⟩, ⟨"§ 27, stk. 2", "A20260064129", "114", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 2", "A20260084229", "15 a", 0⟩, ⟨"§ 3, stk. 1", "A20260084229", "15 b", 1⟩, ⟨"§ 4, stk. 1", "A20260084229", "15 b", 2⟩, ⟨"§ 4, stk. 1", "A20260084229", "15 b", 3⟩, ⟨"§ 12", "A20260084229", "15 b", 1⟩, ⟨"§ 13", "A20260084229", "15 b", 2⟩, ⟨"§ 13", "A20260084229", "15 b", 3⟩, ⟨"§ 14, stk. 1", "A20260084229", "15 b", 1⟩, ⟨"§ 15", "A20260084229", "15 b", 1⟩, ⟨"§ 16", "A20260084229", "15 b", 1⟩, ⟨"§ 17", "A20260084229", "15 b", 1⟩, ⟨"§ 17", "A20260084229", "15 b", 2⟩, ⟨"§ 17", "A20260084229", "15 b", 3⟩, ⟨"§ 21, stk. 1", "A20260084229", "15 b", 2⟩, ⟨"§ 22, stk. 1", "A20260084229", "15 b", 2⟩, ⟨"§ 23, stk. 1", "A20260084229", "15 b", 2⟩, ⟨"§ 24, stk. 1", "A20260084229", "15 b", 2⟩, ⟨"§ 25, stk. 1", "A20260084229", "15 b", 2⟩, ⟨"§ 26, stk. 1", "A20260084229", "15 b", 2⟩, ⟨"§ 33", "A20260084229", "110 c", 1⟩, ⟨"§ 33", "A20260084229", "110 c", 2⟩, ⟨"§ 33", "A20260084229", "110 c", 3⟩, ⟨"§ 33", "A20260084229", "110 c", 4⟩, ⟨"§ 33", "A20260084229", "110 c", 5⟩, ⟨"§ 33", "A20260084229", "110 c", 6⟩, ⟨"§ 33", "A20260084229", "110 c", 7⟩, ⟨"§ 33", "A20260084229", "110 c", 8⟩, ⟨"§ 34, stk. 1", "A20260084229", "110 d", 1⟩, ⟨"§ 34, stk. 1", "A20260084229", "110 d", 6⟩, ⟨"Indledning (hjemmel)", "A20260084229", "15 b", 4⟩, ⟨"Indledning (hjemmel)", "A20260084229", "15 b", 8⟩, ⟨"Indledning (hjemmel)", "A20260084229", "15 c", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "15 c", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "15 d", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "15 d", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "15 e", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79 b", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110 c", 9⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110 c", 10⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20260058805
