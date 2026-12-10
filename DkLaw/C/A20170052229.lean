import DkLaw.Basic
import DkLaw.D.A20170051029
import DkLaw.D.A20170051129

namespace DkLaw.C.A20170052229
open DkLaw

def extRefs_A20170051029_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20170051029", "6", 9⟩]
def expectedExtFaults_A20170051029_0 : List ParaFault := []
theorem ext_verified_A20170051029_0 : checkExtParaRefsTo DkLaw.D.A20170051029.law extRefs_A20170051029_0 = expectedExtFaults_A20170051029_0 := by decide +kernel

def extRefs_A20170051129_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20170051129", "45", 0⟩, ⟨"§ 4, stk. 1", "A20170051129", "47", 0⟩, ⟨"§ 4, stk. 1", "A20170051129", "29", 0⟩, ⟨"§ 5", "A20170051129", "58", 0⟩, ⟨"§ 7", "A20170051129", "12", 0⟩, ⟨"§ 11", "A20170051129", "1", 0⟩, ⟨"§ 11", "A20170051129", "3", 0⟩, ⟨"§ 11", "A20170051129", "5", 0⟩, ⟨"§ 11", "A20170051129", "8", 0⟩, ⟨"§ 11", "A20170051129", "13", 0⟩, ⟨"§ 11", "A20170051129", "15", 0⟩, ⟨"§ 11", "A20170051129", "19", 0⟩, ⟨"§ 11", "A20170051129", "26", 0⟩, ⟨"§ 11", "A20170051129", "31", 2⟩, ⟨"§ 11", "A20170051129", "33", 3⟩, ⟨"§ 11", "A20170051129", "34", 0⟩, ⟨"§ 11", "A20170051129", "40", 0⟩, ⟨"§ 11", "A20170051129", "54 j", 0⟩, ⟨"§ 11", "A20170051129", "58 b", 0⟩, ⟨"§ 14, stk. 1", "A20170051129", "58", 0⟩, ⟨"§ 14, stk. 2", "A20170051129", "45", 0⟩, ⟨"§ 14, stk. 2", "A20170051129", "47", 0⟩]
def expectedExtFaults_A20170051129_0 : List ParaFault := []
theorem ext_verified_A20170051129_0 : checkExtParaRefsTo DkLaw.D.A20170051129.law extRefs_A20170051129_0 = expectedExtFaults_A20170051129_0 := by decide +kernel

end DkLaw.C.A20170052229
