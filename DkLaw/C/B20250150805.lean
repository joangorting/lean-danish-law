import DkLaw.Basic
import DkLaw.D.A20260064129
import DkLaw.D.A20260064229
import DkLaw.D.A20260068029
import DkLaw.D.A20260079329

namespace DkLaw.C.B20250150805
open DkLaw

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260064129", "96", 0⟩, ⟨"§ 1, stk. 1", "A20260064129", "97", 0⟩, ⟨"§ 1, stk. 1", "A20260064129", "98", 0⟩, ⟨"§ 1, stk. 1", "A20260064129", "100", 0⟩, ⟨"§ 1, stk. 1", "A20260064129", "112", 0⟩, ⟨"§ 1, stk. 1", "A20260064129", "113", 0⟩, ⟨"§ 1, stk. 1", "A20260064129", "114", 0⟩, ⟨"§ 1, stk. 1", "A20260064129", "118", 0⟩, ⟨"§ 4, stk. 3", "A20260064129", "96", 0⟩, ⟨"§ 4, stk. 3", "A20260064129", "100", 0⟩, ⟨"§ 4, stk. 5", "A20260064129", "118", 0⟩, ⟨"§ 6", "A20260064129", "97", 0⟩, ⟨"§ 6", "A20260064129", "100", 0⟩, ⟨"Indledning (hjemmel)", "A20260064129", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20260064129", "97", 9⟩, ⟨"Indledning (hjemmel)", "A20260064129", "100", 3⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260064229", "46", 0⟩, ⟨"§ 1, stk. 2", "A20260064229", "47", 0⟩, ⟨"§ 1, stk. 2", "A20260064229", "86", 0⟩, ⟨"§ 1, stk. 2", "A20260064229", "87", 0⟩, ⟨"§ 1, stk. 2", "A20260064229", "89", 0⟩, ⟨"§ 1, stk. 2", "A20260064229", "90", 0⟩, ⟨"§ 1, stk. 2", "A20260064229", "114", 1⟩, ⟨"§ 1, stk. 2", "A20260064229", "120", 1⟩, ⟨"§ 4, stk. 5", "A20260064229", "90", 0⟩, ⟨"§ 5", "A20260064229", "43", 1⟩, ⟨"§ 6", "A20260064229", "89", 0⟩, ⟨"§ 6", "A20260064229", "86", 0⟩, ⟨"§ 8", "A20260064229", "43", 1⟩, ⟨"Indledning (hjemmel)", "A20260064229", "4", 3⟩, ⟨"Indledning (hjemmel)", "A20260064229", "86", 4⟩, ⟨"Indledning (hjemmel)", "A20260064229", "89", 6⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 2", "A20260068029", "11", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20260079329", "5", 2⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

end DkLaw.C.B20250150805
