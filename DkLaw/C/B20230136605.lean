import DkLaw.Basic
import DkLaw.D.A20260064229
import DkLaw.D.A20260066929
import DkLaw.D.A20260068029

namespace DkLaw.C.B20230136605
open DkLaw

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 12, stk. 2", "A20260064229", "142", 1⟩, ⟨"§ 12, stk. 2", "A20260064229", "143", 6⟩, ⟨"§ 12, stk. 2", "A20260064229", "143", 7⟩, ⟨"§ 12, stk. 2", "A20260064229", "151", 0⟩, ⟨"§ 12, stk. 2", "A20260064229", "146", 4⟩, ⟨"§ 12, stk. 2", "A20260064229", "142", 2⟩, ⟨"§ 12, stk. 2", "A20260064229", "142", 3⟩, ⟨"§ 12, stk. 3", "A20260064229", "72", 2⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260066929_0 : List ExtParaRef := [⟨"§ 12, stk. 3", "A20260066929", "10", 0⟩, ⟨"§ 13, stk. 2", "A20260066929", "10", 0⟩]
def expectedExtFaults_A20260066929_0 : List ParaFault := []
theorem ext_verified_A20260066929_0 : checkExtParaRefsTo DkLaw.D.A20260066929.law extRefs_A20260066929_0 = expectedExtFaults_A20260066929_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260068029", "53", 2⟩, ⟨"§ 9, stk. 3", "A20260068029", "11 b", 0⟩, ⟨"§ 9, stk. 3", "A20260068029", "11 c", 0⟩, ⟨"§ 11", "A20260068029", "52 b", 0⟩, ⟨"§ 11", "A20260068029", "52 c", 0⟩, ⟨"§ 13, stk. 3", "A20260068029", "11 c", 1⟩, ⟨"Indledning (hjemmel)", "A20260068029", "58", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

end DkLaw.C.B20230136605
