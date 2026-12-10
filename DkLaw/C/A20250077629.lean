import DkLaw.Basic
import DkLaw.D.A20140033329
import DkLaw.D.A20150123729
import DkLaw.D.A20150123829
import DkLaw.D.A20200039029
import DkLaw.D.A20210006329
import DkLaw.D.A20210112229
import DkLaw.D.A20240014729
import DkLaw.D.A20240033529
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260079429

namespace DkLaw.C.A20250077629
open DkLaw

def extRefs_A20140033329_0 : List ExtParaRef := [⟨"§ 37 a, stk. 1", "A20140033329", "15", 1⟩, ⟨"§ 37 a, stk. 2", "A20140033329", "16", 0⟩, ⟨"§ 37 a, stk. 2", "A20140033329", "17", 0⟩, ⟨"§ 46 a, stk. 2", "A20140033329", "11", 2⟩, ⟨"§ 46 b, stk. 3", "A20140033329", "31", 1⟩, ⟨"§ 46 b, stk. 3", "A20140033329", "31", 2⟩, ⟨"§ 46 b, stk. 3", "A20140033329", "31", 3⟩, ⟨"§ 46 b, stk. 3", "A20140033329", "31", 4⟩]
def expectedExtFaults_A20140033329_0 : List ParaFault := []
theorem ext_verified_A20140033329_0 : checkExtParaRefsTo DkLaw.D.A20140033329.law extRefs_A20140033329_0 = expectedExtFaults_A20140033329_0 := by decide +kernel

def extRefs_A20150123729_0 : List ExtParaRef := [⟨"§ 19, stk. 1", "A20150123729", "71", 0⟩]
def expectedExtFaults_A20150123729_0 : List ParaFault := []
theorem ext_verified_A20150123729_0 : checkExtParaRefsTo DkLaw.D.A20150123729.law extRefs_A20150123729_0 = expectedExtFaults_A20150123729_0 := by decide +kernel

def extRefs_A20150123829_0 : List ExtParaRef := [⟨"§ 501, stk. 5", "A20150123829", "5", 1⟩, ⟨"§ 501, stk. 5", "A20150123829", "19", 0⟩]
def expectedExtFaults_A20150123829_0 : List ParaFault := []
theorem ext_verified_A20150123829_0 : checkExtParaRefsTo DkLaw.D.A20150123829.law extRefs_A20150123829_0 = expectedExtFaults_A20150123829_0 := by decide +kernel

def extRefs_A20200039029_0 : List ExtParaRef := [⟨"§ 229 a, stk. 1", "A20200039029", "22", 1⟩, ⟨"§ 229 a, stk. 1", "A20200039029", "11 a", 1⟩]
def expectedExtFaults_A20200039029_0 : List ParaFault := [⟨"§ 229 a, stk. 1", "A20200039029 § 22", "missing_para"⟩]
theorem ext_verified_A20200039029_0 : checkExtParaRefsTo DkLaw.D.A20200039029.law extRefs_A20200039029_0 = expectedExtFaults_A20200039029_0 := by decide +kernel

def extRefs_A20210006329_0 : List ExtParaRef := [⟨"§ 15 a, stk. 6", "A20210006329", "21 b", 0⟩]
def expectedExtFaults_A20210006329_0 : List ParaFault := []
theorem ext_verified_A20210006329_0 : checkExtParaRefsTo DkLaw.D.A20210006329.law extRefs_A20210006329_0 = expectedExtFaults_A20210006329_0 := by decide +kernel

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 28, stk. 3", "A20210112229", "6", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20240014729_0 : List ExtParaRef := [⟨"§ 206, stk. 4", "A20240014729", "47 c", 0⟩]
def expectedExtFaults_A20240014729_0 : List ParaFault := []
theorem ext_verified_A20240014729_0 : checkExtParaRefsTo DkLaw.D.A20240014729.law extRefs_A20240014729_0 = expectedExtFaults_A20240014729_0 := by decide +kernel

def extRefs_A20240033529_0 : List ExtParaRef := [⟨"§ 142, stk. 1", "A20240033529", "8", 0⟩]
def expectedExtFaults_A20240033529_0 : List ParaFault := []
theorem ext_verified_A20240033529_0 : checkExtParaRefsTo DkLaw.D.A20240033529.law extRefs_A20240033529_0 = expectedExtFaults_A20240033529_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 514, stk. 4", "A20250129429", "78", 0⟩, ⟨"§ 514, stk. 4", "A20250129429", "79", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 43, stk. 2", "A20250129829", "92", 0⟩, ⟨"§ 43, stk. 3", "A20250129829", "392", 2⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260079429_0 : List ExtParaRef := [⟨"§ 155, stk. 5", "A20260079429", "69", 0⟩]
def expectedExtFaults_A20260079429_0 : List ParaFault := []
theorem ext_verified_A20260079429_0 : checkExtParaRefsTo DkLaw.D.A20260079429.law extRefs_A20260079429_0 = expectedExtFaults_A20260079429_0 := by decide +kernel

end DkLaw.C.A20250077629
