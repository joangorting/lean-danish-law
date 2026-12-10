import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20260024229
import DkLaw.D.A20260064129
import DkLaw.D.A20260064229
import DkLaw.D.A20260068029
import DkLaw.D.A20260089629

namespace DkLaw.C.B20250155905
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20140043329", "22", 0⟩, ⟨"§ 4, stk. 1", "A20140043329", "24", 0⟩, ⟨"§ 16, stk. 2", "A20140043329", "22", 0⟩, ⟨"§ 16, stk. 2", "A20140043329", "24", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20260024229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260024229", "2", 1⟩, ⟨"§ 1, stk. 3", "A20260024229", "4", 1⟩, ⟨"§ 1, stk. 3", "A20260024229", "2 a", 1⟩, ⟨"§ 1, stk. 3", "A20260024229", "2 a", 2⟩, ⟨"§ 2, stk. 1", "A20260024229", "5", 1⟩, ⟨"§ 3, stk. 1", "A20260024229", "5", 1⟩, ⟨"§ 3, stk. 2", "A20260024229", "12", 1⟩, ⟨"§ 3, stk. 2", "A20260024229", "5", 1⟩, ⟨"§ 3, stk. 2", "A20260024229", "6", 0⟩, ⟨"§ 3, stk. 3", "A20260024229", "5", 7⟩, ⟨"§ 4, stk. 2", "A20260024229", "5", 7⟩, ⟨"§ 5", "A20260024229", "5 a", 0⟩, ⟨"§ 6, stk. 1", "A20260024229", "5", 10⟩, ⟨"§ 6, stk. 2", "A20260024229", "5", 10⟩, ⟨"§ 7", "A20260024229", "8", 2⟩, ⟨"§ 8, stk. 1", "A20260024229", "8", 1⟩, ⟨"§ 8, stk. 1", "A20260024229", "8", 2⟩, ⟨"§ 9", "A20260024229", "8", 1⟩, ⟨"§ 9", "A20260024229", "8", 2⟩, ⟨"§ 10, stk. 1", "A20260024229", "4", 1⟩, ⟨"§ 11, stk. 2", "A20260024229", "16", 3⟩, ⟨"§ 12", "A20260024229", "17", 1⟩, ⟨"§ 13", "A20260024229", "17", 2⟩, ⟨"§ 14, stk. 1", "A20260024229", "4", 1⟩, ⟨"§ 15, stk. 1", "A20260024229", "9", 1⟩, ⟨"§ 15, stk. 1", "A20260024229", "2", 0⟩, ⟨"§ 16, stk. 1", "A20260024229", "18 a", 0⟩, ⟨"§ 16, stk. 1", "A20260024229", "18 b", 1⟩, ⟨"§ 16, stk. 3", "A20260024229", "18 b", 3⟩, ⟨"§ 17", "A20260024229", "18 g", 0⟩, ⟨"§ 19, stk. 1", "A20260024229", "18 b", 5⟩, ⟨"§ 21, stk. 1", "A20260024229", "18 g", 1⟩, ⟨"§ 22", "A20260024229", "2", 1⟩, ⟨"§ 23, stk. 1", "A20260024229", "23", 1⟩, ⟨"§ 23, stk. 1", "A20260024229", "4", 1⟩, ⟨"§ 24, stk. 1", "A20260024229", "23", 2⟩, ⟨"§ 24, stk. 4", "A20260024229", "5", 9⟩, ⟨"§ 25, stk. 1", "A20260024229", "8", 1⟩, ⟨"§ 26, stk. 1", "A20260024229", "23", 3⟩, ⟨"§ 26, stk. 1", "A20260024229", "18 a", 0⟩, ⟨"§ 27, stk. 1", "A20260024229", "23 a", 0⟩, ⟨"§ 28", "A20260024229", "2", 0⟩, ⟨"§ 29, stk. 2", "A20260024229", "2", 0⟩, ⟨"Indledning (hjemmel)", "A20260024229", "2", 3⟩, ⟨"Indledning (hjemmel)", "A20260024229", "5", 12⟩, ⟨"Indledning (hjemmel)", "A20260024229", "5 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260024229", "6", 4⟩, ⟨"Indledning (hjemmel)", "A20260024229", "7", 8⟩, ⟨"Indledning (hjemmel)", "A20260024229", "8", 3⟩, ⟨"Indledning (hjemmel)", "A20260024229", "9", 2⟩, ⟨"Indledning (hjemmel)", "A20260024229", "12", 6⟩, ⟨"Indledning (hjemmel)", "A20260024229", "16", 4⟩, ⟨"Indledning (hjemmel)", "A20260024229", "18 b", 6⟩, ⟨"Indledning (hjemmel)", "A20260024229", "18 c", 3⟩, ⟨"Indledning (hjemmel)", "A20260024229", "18 f", 9⟩, ⟨"Indledning (hjemmel)", "A20260024229", "18 g", 5⟩, ⟨"Indledning (hjemmel)", "A20260024229", "21", 0⟩, ⟨"Indledning (hjemmel)", "A20260024229", "23", 7⟩, ⟨"Indledning (hjemmel)", "A20260024229", "23 a", 1⟩]
def expectedExtFaults_A20260024229_0 : List ParaFault := []
theorem ext_verified_A20260024229_0 : checkExtParaRefsTo DkLaw.D.A20260024229.law extRefs_A20260024229_0 = expectedExtFaults_A20260024229_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20260064129", "108", 0⟩, ⟨"§ 1, stk. 4", "A20260064129", "95", 0⟩, ⟨"§ 1, stk. 4", "A20260064129", "96", 0⟩, ⟨"§ 18, stk. 3", "A20260064129", "95", 0⟩, ⟨"§ 18, stk. 3", "A20260064129", "96", 0⟩, ⟨"§ 19, stk. 1", "A20260064129", "95", 0⟩, ⟨"§ 19, stk. 1", "A20260064129", "96", 0⟩, ⟨"§ 24, stk. 2", "A20260064129", "101", 0⟩, ⟨"§ 24, stk. 2", "A20260064129", "101 a", 0⟩, ⟨"§ 26, stk. 1", "A20260064129", "95", 0⟩, ⟨"§ 26, stk. 1", "A20260064129", "96", 0⟩, ⟨"Indledning (hjemmel)", "A20260064129", "14", 8⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20260064229", "43", 3⟩, ⟨"§ 1, stk. 4", "A20260064229", "43", 1⟩, ⟨"§ 5", "A20260064229", "43", 1⟩, ⟨"§ 14, stk. 1", "A20260064229", "43", 1⟩, ⟨"§ 24, stk. 2", "A20260064229", "33", 0⟩, ⟨"§ 25, stk. 2", "A20260064229", "43", 3⟩, ⟨"§ 25, stk. 3", "A20260064229", "43", 1⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 6, stk. 3", "A20260068029", "9", 0⟩, ⟨"§ 6, stk. 3", "A20260068029", "9 a", 0⟩, ⟨"§ 9", "A20260068029", "9", 0⟩, ⟨"§ 9", "A20260068029", "9 a", 0⟩, ⟨"§ 18, stk. 3", "A20260068029", "9", 0⟩, ⟨"§ 18, stk. 3", "A20260068029", "9 b", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 6, stk. 3", "A20260089629", "141", 1⟩, ⟨"§ 9", "A20260089629", "141", 1⟩, ⟨"§ 24, stk. 2", "A20260089629", "141", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20250155905
