import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20260098229

namespace DkLaw.C.B20220101705
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 11, stk. 4", "A20140043329", "24", 3⟩, ⟨"§ 11, stk. 4", "A20140043329", "24", 1⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098229", "78", 1⟩, ⟨"§ 1, stk. 1", "A20260098229", "78", 2⟩, ⟨"§ 7, stk. 1", "A20260098229", "78", 3⟩, ⟨"§ 9, stk. 4", "A20260098229", "78", 4⟩, ⟨"§ 10, stk. 1", "A20260098229", "78", 4⟩, ⟨"§ 12, stk. 1", "A20260098229", "78", 2⟩, ⟨"Indledning (hjemmel)", "A20260098229", "78", 5⟩, ⟨"Indledning (hjemmel)", "A20260098229", "105", 2⟩, ⟨"Indledning (hjemmel)", "A20260098229", "111", 3⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20220101705
