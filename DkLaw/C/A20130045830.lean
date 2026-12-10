import DkLaw.Basic
import DkLaw.D.A20130045730
import DkLaw.D.A20140003129
import DkLaw.D.A20200135429
import DkLaw.D.A20250031829
import DkLaw.D.A20250031929

namespace DkLaw.C.A20130045830
open DkLaw

def extRefs_A20130045730_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20130045730", "2", 0⟩, ⟨"§ 3, stk. 1", "A20130045730", "4", 0⟩, ⟨"§ 7, stk. 1", "A20130045730", "4", 1⟩, ⟨"§ 7, stk. 1", "A20130045730", "3", 0⟩]
def expectedExtFaults_A20130045730_0 : List ParaFault := []
theorem ext_verified_A20130045730_0 : checkExtParaRefsTo DkLaw.D.A20130045730.law extRefs_A20130045730_0 = expectedExtFaults_A20130045730_0 := by decide +kernel

def extRefs_A20140003129_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20140003129", "4", 0⟩]
def expectedExtFaults_A20140003129_0 : List ParaFault := []
theorem ext_verified_A20140003129_0 : checkExtParaRefsTo DkLaw.D.A20140003129.law extRefs_A20140003129_0 = expectedExtFaults_A20140003129_0 := by decide +kernel

def extRefs_A20200135429_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20200135429", "17 a", 0⟩]
def expectedExtFaults_A20200135429_0 : List ParaFault := []
theorem ext_verified_A20200135429_0 : checkExtParaRefsTo DkLaw.D.A20200135429.law extRefs_A20200135429_0 = expectedExtFaults_A20200135429_0 := by decide +kernel

def extRefs_A20250031829_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20250031829", "3", 0⟩]
def expectedExtFaults_A20250031829_0 : List ParaFault := []
theorem ext_verified_A20250031829_0 : checkExtParaRefsTo DkLaw.D.A20250031829.law extRefs_A20250031829_0 = expectedExtFaults_A20250031829_0 := by decide +kernel

def extRefs_A20250031929_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20250031929", "18", 1⟩, ⟨"§ 7, stk. 1", "A20250031929", "2", 1⟩, ⟨"§ 7, stk. 1", "A20250031929", "4", 1⟩]
def expectedExtFaults_A20250031929_0 : List ParaFault := []
theorem ext_verified_A20250031929_0 : checkExtParaRefsTo DkLaw.D.A20250031929.law extRefs_A20250031929_0 = expectedExtFaults_A20250031929_0 := by decide +kernel

end DkLaw.C.A20130045830
