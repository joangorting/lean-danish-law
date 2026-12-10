import DkLaw.Basic
import DkLaw.D.A20200014529
import DkLaw.D.A20240142029
import DkLaw.D.A20260043229
import DkLaw.D.A20260043329
import DkLaw.D.A20260046329

namespace DkLaw.C.A20250146229
open DkLaw

def extRefs_A20200014529_0 : List ExtParaRef := [⟨"§ 19, stk. 3", "A20200014529", "30", 0⟩]
def expectedExtFaults_A20200014529_0 : List ParaFault := []
theorem ext_verified_A20200014529_0 : checkExtParaRefsTo DkLaw.D.A20200014529.law extRefs_A20200014529_0 = expectedExtFaults_A20200014529_0 := by decide +kernel

def extRefs_A20240142029_0 : List ExtParaRef := [⟨"§ 15", "A20240142029", "24", 0⟩, ⟨"§ 15", "A20240142029", "25", 2⟩, ⟨"§ 15", "A20240142029", "28", 1⟩, ⟨"§ 15", "A20240142029", "32", 1⟩, ⟨"§ 15", "A20240142029", "34", 0⟩]
def expectedExtFaults_A20240142029_0 : List ParaFault := []
theorem ext_verified_A20240142029_0 : checkExtParaRefsTo DkLaw.D.A20240142029.law extRefs_A20240142029_0 = expectedExtFaults_A20240142029_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1 a, stk. 1", "A20260043229", "308", 0⟩, ⟨"§ 14, stk. 2", "A20260043229", "345", 0⟩, ⟨"§ 14, stk. 2", "A20260043229", "345", 15⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260043329_0 : List ExtParaRef := [⟨"§ 13 c, stk. 3", "A20260043329", "26", 1⟩, ⟨"§ 13 e, stk. 1", "A20260043329", "26", 1⟩, ⟨"§ 13 e, stk. 1", "A20260043329", "14", 5⟩, ⟨"§ 13 e, stk. 1", "A20260043329", "15", 0⟩]
def expectedExtFaults_A20260043329_0 : List ParaFault := []
theorem ext_verified_A20260043329_0 : checkExtParaRefsTo DkLaw.D.A20260043329.law extRefs_A20260043329_0 = expectedExtFaults_A20260043329_0 := by decide +kernel

def extRefs_A20260046329_0 : List ExtParaRef := [⟨"§ 2", "A20260046329", "5", 0⟩, ⟨"§ 2", "A20260046329", "7", 0⟩, ⟨"§ 8, stk. 2", "A20260046329", "75", 1⟩]
def expectedExtFaults_A20260046329_0 : List ParaFault := []
theorem ext_verified_A20260046329_0 : checkExtParaRefsTo DkLaw.D.A20260046329.law extRefs_A20260046329_0 = expectedExtFaults_A20260046329_0 := by decide +kernel

end DkLaw.C.A20250146229
