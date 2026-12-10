import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20170051129
import DkLaw.D.A20250033129
import DkLaw.D.A20260098429

namespace DkLaw.C.A20100052930
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20170051129_0 : List ExtParaRef := [⟨"§ 11, stk. 2", "A20170051129", "26", 0⟩]
def expectedExtFaults_A20170051129_0 : List ParaFault := []
theorem ext_verified_A20170051129_0 : checkExtParaRefsTo DkLaw.D.A20170051129.law extRefs_A20170051129_0 = expectedExtFaults_A20170051129_0 := by decide +kernel

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 14, stk. 2", "A20250033129", "140", 0⟩, ⟨"§ 14, stk. 2", "A20250033129", "141", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 18", "A20260098429", "1", 1⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.A20100052930
