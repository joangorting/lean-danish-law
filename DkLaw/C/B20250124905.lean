import DkLaw.Basic
import DkLaw.D.A20240100629
import DkLaw.D.A20260064229
import DkLaw.D.A20260066929
import DkLaw.D.A20260068029

namespace DkLaw.C.B20250124905
open DkLaw

def extRefs_A20240100629_0 : List ExtParaRef := [⟨"§ 9, stk. 3", "A20240100629", "15", 1⟩]
def expectedExtFaults_A20240100629_0 : List ParaFault := []
theorem ext_verified_A20240100629_0 : checkExtParaRefsTo DkLaw.D.A20240100629.law extRefs_A20240100629_0 = expectedExtFaults_A20240100629_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 9, stk. 2", "A20260064229", "72", 2⟩, ⟨"§ 9, stk. 2", "A20260064229", "142", 2⟩, ⟨"§ 9, stk. 2", "A20260064229", "142", 3⟩, ⟨"§ 9, stk. 3", "A20260064229", "42", 4⟩, ⟨"§ 9, stk. 3", "A20260064229", "105", 0⟩, ⟨"§ 9, stk. 4", "A20260064229", "72", 2⟩, ⟨"§ 9, stk. 4", "A20260064229", "142", 2⟩, ⟨"§ 9, stk. 4", "A20260064229", "142", 3⟩, ⟨"§ 11, stk. 2", "A20260064229", "72", 3⟩, ⟨"§ 11, stk. 2", "A20260064229", "142", 4⟩, ⟨"§ 12, stk. 2", "A20260064229", "72", 3⟩, ⟨"§ 12, stk. 2", "A20260064229", "143", 5⟩, ⟨"§ 13", "A20260064229", "140", 4⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260066929_0 : List ExtParaRef := [⟨"§ 13", "A20260066929", "15 a", 4⟩]
def expectedExtFaults_A20260066929_0 : List ParaFault := []
theorem ext_verified_A20260066929_0 : checkExtParaRefsTo DkLaw.D.A20260066929.law extRefs_A20260066929_0 = expectedExtFaults_A20260066929_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260068029", "18", 0⟩, ⟨"§ 1, stk. 1", "A20260068029", "19", 1⟩, ⟨"§ 1, stk. 3", "A20260068029", "19", 2⟩, ⟨"§ 1, stk. 5", "A20260068029", "19", 2⟩, ⟨"§ 1, stk. 6", "A20260068029", "19", 0⟩, ⟨"§ 1, stk. 6", "A20260068029", "19", 1⟩, ⟨"§ 2", "A20260068029", "19", 2⟩, ⟨"§ 3, stk. 1", "A20260068029", "20", 1⟩, ⟨"§ 3, stk. 2", "A20260068029", "20", 1⟩, ⟨"Indledning (hjemmel)", "A20260068029", "21", 1⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

end DkLaw.C.B20250124905
