import DkLaw.Basic
import DkLaw.D.A20170023129
import DkLaw.D.A20170041030
import DkLaw.D.A20190112129
import DkLaw.D.A20240028929
import DkLaw.D.A20250129829

namespace DkLaw.C.A20190083629
open DkLaw

def extRefs_A20170023129_0 : List ExtParaRef := [⟨"§ 19, stk. 1", "A20170023129", "16", 0⟩]
def expectedExtFaults_A20170023129_0 : List ParaFault := []
theorem ext_verified_A20170023129_0 : checkExtParaRefsTo DkLaw.D.A20170023129.law extRefs_A20170023129_0 = expectedExtFaults_A20170023129_0 := by decide +kernel

def extRefs_A20170041030_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20170041030", "1", 2⟩]
def expectedExtFaults_A20170041030_0 : List ParaFault := []
theorem ext_verified_A20170041030_0 : checkExtParaRefsTo DkLaw.D.A20170041030.law extRefs_A20170041030_0 = expectedExtFaults_A20170041030_0 := by decide +kernel

def extRefs_A20190112129_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20190112129", "3", 0⟩, ⟨"§ 8, stk. 1", "A20190112129", "5", 0⟩, ⟨"§ 8, stk. 1", "A20190112129", "8", 2⟩]
def expectedExtFaults_A20190112129_0 : List ParaFault := []
theorem ext_verified_A20190112129_0 : checkExtParaRefsTo DkLaw.D.A20190112129.law extRefs_A20190112129_0 = expectedExtFaults_A20190112129_0 := by decide +kernel

def extRefs_A20240028929_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20240028929", "3", 2⟩]
def expectedExtFaults_A20240028929_0 : List ParaFault := []
theorem ext_verified_A20240028929_0 : checkExtParaRefsTo DkLaw.D.A20240028929.law extRefs_A20240028929_0 = expectedExtFaults_A20240028929_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 7 d", "A20250129829", "178", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20190083629
