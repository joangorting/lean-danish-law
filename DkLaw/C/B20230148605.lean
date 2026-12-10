import DkLaw.Basic
import DkLaw.D.A20180170530
import DkLaw.D.A20260064229

namespace DkLaw.C.B20230148605
open DkLaw

def extRefs_A20180170530_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20180170530", "14", 0⟩, ⟨"§ 5, stk. 2", "A20180170530", "17", 0⟩, ⟨"§ 5, stk. 3", "A20180170530", "14", 0⟩, ⟨"§ 5, stk. 3", "A20180170530", "17", 0⟩]
def expectedExtFaults_A20180170530_0 : List ParaFault := []
theorem ext_verified_A20180170530_0 : checkExtParaRefsTo DkLaw.D.A20180170530.law extRefs_A20180170530_0 = expectedExtFaults_A20180170530_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260064229", "198", 0⟩, ⟨"§ 3, stk. 1", "A20260064229", "198", 1⟩, ⟨"§ 5, stk. 1", "A20260064229", "113", 0⟩, ⟨"§ 5, stk. 1", "A20260064229", "121", 0⟩, ⟨"§ 5, stk. 2", "A20260064229", "46", 0⟩, ⟨"§ 5, stk. 2", "A20260064229", "47", 0⟩, ⟨"§ 5, stk. 2", "A20260064229", "114", 1⟩, ⟨"§ 5, stk. 2", "A20260064229", "120", 0⟩, ⟨"§ 5, stk. 3", "A20260064229", "46", 0⟩, ⟨"§ 5, stk. 3", "A20260064229", "47", 0⟩, ⟨"§ 5, stk. 3", "A20260064229", "114", 1⟩, ⟨"§ 5, stk. 3", "A20260064229", "120", 0⟩, ⟨"Indledning (hjemmel)", "A20260064229", "198", 4⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

end DkLaw.C.B20230148605
