import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20230146129
import DkLaw.D.A20240020029

namespace DkLaw.C.B20240123505
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 24, stk. 2", "A20140045929", "4", 1⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20230146129_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20230146129", "10", 0⟩, ⟨"§ 3, stk. 2", "A20230146129", "15", 0⟩]
def expectedExtFaults_A20230146129_0 : List ParaFault := []
theorem ext_verified_A20230146129_0 : checkExtParaRefsTo DkLaw.D.A20230146129.law extRefs_A20230146129_0 = expectedExtFaults_A20230146129_0 := by decide +kernel

def extRefs_A20240020029_0 : List ExtParaRef := [⟨"§ 1", "A20240020029", "1", 1⟩, ⟨"§ 2, stk. 1", "A20240020029", "1", 1⟩, ⟨"§ 2, stk. 1", "A20240020029", "2", 1⟩, ⟨"§ 2, stk. 2", "A20240020029", "1", 2⟩, ⟨"§ 2, stk. 2", "A20240020029", "2", 4⟩, ⟨"§ 2, stk. 2", "A20240020029", "2", 5⟩, ⟨"§ 2, stk. 2", "A20240020029", "3 b", 2⟩, ⟨"§ 4", "A20240020029", "1", 1⟩, ⟨"§ 4", "A20240020029", "5", 2⟩, ⟨"§ 5, stk. 2", "A20240020029", "1", 1⟩, ⟨"§ 6, stk. 1", "A20240020029", "1", 1⟩, ⟨"§ 6, stk. 2", "A20240020029", "1", 1⟩, ⟨"§ 7, stk. 2", "A20240020029", "1", 1⟩, ⟨"§ 7, stk. 2", "A20240020029", "5", 2⟩, ⟨"§ 7, stk. 4", "A20240020029", "1", 1⟩, ⟨"§ 7, stk. 4", "A20240020029", "1", 2⟩, ⟨"§ 13, stk. 5", "A20240020029", "1", 1⟩, ⟨"§ 13, stk. 5", "A20240020029", "5", 2⟩, ⟨"§ 25, stk. 3", "A20240020029", "1", 1⟩, ⟨"§ 29", "A20240020029", "3", 3⟩, ⟨"Indledning (hjemmel)", "A20240020029", "3", 3⟩]
def expectedExtFaults_A20240020029_0 : List ParaFault := []
theorem ext_verified_A20240020029_0 : checkExtParaRefsTo DkLaw.D.A20240020029.law extRefs_A20240020029_0 = expectedExtFaults_A20240020029_0 := by decide +kernel

end DkLaw.C.B20240123505
