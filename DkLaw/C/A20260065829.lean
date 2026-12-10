import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20190028029
import DkLaw.D.A20200023729
import DkLaw.D.A20260038129
import DkLaw.D.A20260042029
import DkLaw.D.A20260068029
import DkLaw.D.A20260087029

namespace DkLaw.C.A20260065829
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 38, stk. 3", "A20120010129", "2", 1⟩, ⟨"§ 38, stk. 5", "A20120010129", "9", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20190028029_0 : List ExtParaRef := [⟨"§ 31 a", "A20190028029", "8", 2⟩]
def expectedExtFaults_A20190028029_0 : List ParaFault := []
theorem ext_verified_A20190028029_0 : checkExtParaRefsTo DkLaw.D.A20190028029.law extRefs_A20190028029_0 = expectedExtFaults_A20190028029_0 := by decide +kernel

def extRefs_A20200023729_0 : List ExtParaRef := [⟨"§ 45, stk. 3", "A20200023729", "3", 1⟩]
def expectedExtFaults_A20200023729_0 : List ParaFault := []
theorem ext_verified_A20200023729_0 : checkExtParaRefsTo DkLaw.D.A20200023729.law extRefs_A20200023729_0 = expectedExtFaults_A20200023729_0 := by decide +kernel

def extRefs_A20260038129_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260038129", "18", 0⟩]
def expectedExtFaults_A20260038129_0 : List ParaFault := []
theorem ext_verified_A20260038129_0 : checkExtParaRefsTo DkLaw.D.A20260038129.law extRefs_A20260038129_0 = expectedExtFaults_A20260038129_0 := by decide +kernel

def extRefs_A20260042029_0 : List ExtParaRef := [⟨"§ 26, stk. 6", "A20260042029", "9", 1⟩, ⟨"§ 40, stk. 1", "A20260042029", "33", 0⟩, ⟨"§ 41 a, stk. 1", "A20260042029", "33", 0⟩, ⟨"§ 42, stk. 4", "A20260042029", "9", 2⟩, ⟨"§ 42, stk. 4", "A20260042029", "9", 3⟩]
def expectedExtFaults_A20260042029_0 : List ParaFault := []
theorem ext_verified_A20260042029_0 : checkExtParaRefsTo DkLaw.D.A20260042029.law extRefs_A20260042029_0 = expectedExtFaults_A20260042029_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 44", "A20260068029", "9 a", 1⟩, ⟨"§ 44", "A20260068029", "9 a", 2⟩, ⟨"§ 44", "A20260068029", "9 a", 4⟩, ⟨"§ 44", "A20260068029", "9 a", 6⟩, ⟨"§ 44", "A20260068029", "9 c", 2⟩, ⟨"§ 44", "A20260068029", "9 c", 4⟩, ⟨"§ 44", "A20260068029", "9 c", 5⟩, ⟨"§ 44", "A20260068029", "9 c", 6⟩, ⟨"§ 44", "A20260068029", "9 c", 12⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260087029", "22 a", 1⟩, ⟨"§ 1, stk. 2", "A20260087029", "9 a", 0⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := [⟨"§ 1, stk. 2", "A20260087029 § 22 a", "repealed_para"⟩]
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.A20260065829
