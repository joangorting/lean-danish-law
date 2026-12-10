import DkLaw.Basic
import DkLaw.D.A20250103829
import DkLaw.D.A20260020729
import DkLaw.D.A20260038729
import DkLaw.D.A20260064129
import DkLaw.D.A20260064229
import DkLaw.D.A20260074729
import DkLaw.D.A20260079329

namespace DkLaw.C.A20260087029
open DkLaw

def extRefs_A20250103829_0 : List ExtParaRef := [⟨"§ 40, stk. 3", "A20250103829", "8", 4⟩]
def expectedExtFaults_A20250103829_0 : List ParaFault := []
theorem ext_verified_A20250103829_0 : checkExtParaRefsTo DkLaw.D.A20250103829.law extRefs_A20250103829_0 = expectedExtFaults_A20250103829_0 := by decide +kernel

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 5, stk. 6", "A20260020729", "61 a", 1⟩, ⟨"§ 11 a, stk. 1", "A20260020729", "61 a", 1⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

def extRefs_A20260038729_0 : List ExtParaRef := [⟨"§ 7 a, stk. 2", "A20260038729", "6", 1⟩]
def expectedExtFaults_A20260038729_0 : List ParaFault := []
theorem ext_verified_A20260038729_0 : checkExtParaRefsTo DkLaw.D.A20260038729.law extRefs_A20260038729_0 = expectedExtFaults_A20260038729_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 54, stk. 3", "A20260064129", "109", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 26, stk. 4", "A20260064229", "83", 0⟩, ⟨"§ 26, stk. 4", "A20260064229", "84", 0⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260074729_0 : List ExtParaRef := [⟨"§ 45, stk. 2", "A20260074729", "1 c", 0⟩]
def expectedExtFaults_A20260074729_0 : List ParaFault := []
theorem ext_verified_A20260074729_0 : checkExtParaRefsTo DkLaw.D.A20260074729.law extRefs_A20260074729_0 = expectedExtFaults_A20260074729_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 50, stk. 3", "A20260079329", "16", 0⟩, ⟨"§ 50, stk. 3", "A20260079329", "20", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

end DkLaw.C.A20260087029
