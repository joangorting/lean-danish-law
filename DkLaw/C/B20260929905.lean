import DkLaw.Basic
import DkLaw.D.A19530016930
import DkLaw.D.A20120010129
import DkLaw.D.A20170051029
import DkLaw.D.A20170051129

namespace DkLaw.C.B20260929905
open DkLaw

def extRefs_A19530016930_0 : List ExtParaRef := [⟨"§ 1, stk. 9", "A19530016930", "32", 7⟩, ⟨"§ 7, stk. 7", "A19530016930", "71", 6⟩, ⟨"§ 7, stk. 7", "A19530016930", "71", 0⟩, ⟨"§ 15, stk. 1", "A19530016930", "42", 0⟩, ⟨"§ 17, stk. 4", "A19530016930", "57", 0⟩, ⟨"§ 19, stk. 1", "A19530016930", "38", 0⟩, ⟨"§ 20, stk. 9", "A19530016930", "15", 2⟩, ⟨"§ 21, stk. 1", "A19530016930", "53", 0⟩, ⟨"§ 25", "A19530016930", "57", 0⟩, ⟨"§ 25", "A19530016930", "17", 0⟩]
def expectedExtFaults_A19530016930_0 : List ParaFault := []
theorem ext_verified_A19530016930_0 : checkExtParaRefsTo DkLaw.D.A19530016930.law extRefs_A19530016930_0 = expectedExtFaults_A19530016930_0 := by decide +kernel

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 44, stk. 2", "A20120010129", "18 c", 0⟩, ⟨"§ 44, stk. 3", "A20120010129", "18 b", 0⟩, ⟨"§ 48, stk. 2", "A20120010129", "18 a", 5⟩, ⟨"§ 48, stk. 3", "A20120010129", "18 a", 5⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20170051029_0 : List ExtParaRef := [⟨"§ 49", "A20170051029", "1", 2⟩]
def expectedExtFaults_A20170051029_0 : List ParaFault := []
theorem ext_verified_A20170051029_0 : checkExtParaRefsTo DkLaw.D.A20170051029.law extRefs_A20170051029_0 = expectedExtFaults_A20170051029_0 := by decide +kernel

def extRefs_A20170051129_0 : List ExtParaRef := [⟨"§ 46, stk. 3", "A20170051129", "45", 0⟩, ⟨"§ 46, stk. 3", "A20170051129", "47", 0⟩, ⟨"§ 48, stk. 2", "A20170051129", "45", 0⟩, ⟨"§ 48, stk. 2", "A20170051129", "49", 0⟩, ⟨"§ 48, stk. 3", "A20170051129", "49", 0⟩]
def expectedExtFaults_A20170051129_0 : List ParaFault := []
theorem ext_verified_A20170051129_0 : checkExtParaRefsTo DkLaw.D.A20170051129.law extRefs_A20170051129_0 = expectedExtFaults_A20170051129_0 := by decide +kernel

end DkLaw.C.B20260929905
