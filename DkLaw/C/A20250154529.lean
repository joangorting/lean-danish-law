import DkLaw.Basic
import DkLaw.D.A20190081729
import DkLaw.D.A20200014529
import DkLaw.D.A20240001229
import DkLaw.D.A20240142029
import DkLaw.D.A20250129429
import DkLaw.D.A20250150029
import DkLaw.D.A20250153929
import DkLaw.D.A20260043229

namespace DkLaw.C.A20250154529
open DkLaw

def extRefs_A20190081729_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20190081729", "7 c", 0⟩, ⟨"§ 11 a, stk. 1", "A20190081729", "16", 0⟩]
def expectedExtFaults_A20190081729_0 : List ParaFault := []
theorem ext_verified_A20190081729_0 : checkExtParaRefsTo DkLaw.D.A20190081729.law extRefs_A20190081729_0 = expectedExtFaults_A20190081729_0 := by decide +kernel

def extRefs_A20200014529_0 : List ExtParaRef := [⟨"§ 21, stk. 4", "A20200014529", "30", 0⟩]
def expectedExtFaults_A20200014529_0 : List ParaFault := []
theorem ext_verified_A20200014529_0 : checkExtParaRefsTo DkLaw.D.A20200014529.law extRefs_A20200014529_0 = expectedExtFaults_A20200014529_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 19, stk. 6", "A20240001229", "6 d", 2⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := [⟨"§ 19, stk. 6", "A20240001229 § 6 d", "missing_para"⟩]
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20240142029_0 : List ExtParaRef := [⟨"§ 18, stk. 1", "A20240142029", "11 a", 0⟩, ⟨"§ 18, stk. 1", "A20240142029", "11 b", 0⟩]
def expectedExtFaults_A20240142029_0 : List ParaFault := []
theorem ext_verified_A20240142029_0 : checkExtParaRefsTo DkLaw.D.A20240142029.law extRefs_A20240142029_0 = expectedExtFaults_A20240142029_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 19, stk. 1", "A20250129429", "152", 0⟩, ⟨"§ 19, stk. 1", "A20250129429", "152 e", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20250150029", "8 a", 1⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20250153929_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250153929", "1", 2⟩]
def expectedExtFaults_A20250153929_0 : List ParaFault := []
theorem ext_verified_A20250153929_0 : checkExtParaRefsTo DkLaw.D.A20250153929.law extRefs_A20250153929_0 = expectedExtFaults_A20250153929_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 15, stk. 2", "A20260043229", "345", 12⟩, ⟨"§ 21, stk. 1", "A20260043229", "15", 2⟩, ⟨"§ 21, stk. 1", "A20260043229", "345", 7⟩, ⟨"§ 21, stk. 2", "A20260043229", "15", 2⟩, ⟨"§ 21, stk. 2", "A20260043229", "345", 7⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.A20250154529
