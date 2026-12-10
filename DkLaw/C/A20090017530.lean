import DkLaw.Basic
import DkLaw.D.A20200012129
import DkLaw.D.A20240020929
import DkLaw.D.A20240046029
import DkLaw.D.A20240104029

namespace DkLaw.C.A20090017530
open DkLaw

def extRefs_A20200012129_0 : List ExtParaRef := [⟨"§ 3", "A20200012129", "13", 8⟩]
def expectedExtFaults_A20200012129_0 : List ParaFault := [⟨"§ 3", "A20200012129 § 13", "missing_para"⟩]
theorem ext_verified_A20200012129_0 : checkExtParaRefsTo DkLaw.D.A20200012129.law extRefs_A20200012129_0 = expectedExtFaults_A20200012129_0 := by decide +kernel

def extRefs_A20240020929_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20240020929", "57", 2⟩, ⟨"§ 7", "A20240020929", "57", 3⟩, ⟨"§ 8, stk. 1", "A20240020929", "57", 4⟩, ⟨"§ 9, stk. 2", "A20240020929", "57", 2⟩, ⟨"§ 9, stk. 2", "A20240020929", "57", 3⟩]
def expectedExtFaults_A20240020929_0 : List ParaFault := []
theorem ext_verified_A20240020929_0 : checkExtParaRefsTo DkLaw.D.A20240020929.law extRefs_A20240020929_0 = expectedExtFaults_A20240020929_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 3", "A20240046029", "56", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240104029", "2", 5⟩, ⟨"§ 2, stk. 1", "A20240104029", "2", 6⟩, ⟨"§ 4", "A20240104029", "4", 1⟩, ⟨"§ 6, stk. 1", "A20240104029", "12", 1⟩, ⟨"§ 6, stk. 1", "A20240104029", "12", 4⟩, ⟨"§ 6, stk. 2", "A20240104029", "12", 4⟩, ⟨"§ 6, stk. 2", "A20240104029", "12", 1⟩, ⟨"§ 9, stk. 2", "A20240104029", "2", 5⟩, ⟨"§ 9, stk. 2", "A20240104029", "2", 6⟩, ⟨"§ 9, stk. 2", "A20240104029", "2", 3⟩, ⟨"§ 9, stk. 2", "A20240104029", "2", 4⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := []
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

end DkLaw.C.A20090017530
