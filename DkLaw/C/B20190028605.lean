import DkLaw.Basic
import DkLaw.D.A20190076629
import DkLaw.D.A20190077329
import DkLaw.D.A20230107429
import DkLaw.D.A20250129829
import DkLaw.D.A20260066229
import DkLaw.D.A20260066329
import DkLaw.D.A20260066929

namespace DkLaw.C.B20190028605
open DkLaw

def extRefs_A20190076629_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20190076629", "23", 0⟩, ⟨"§ 4, stk. 1", "A20190076629", "16", 1⟩, ⟨"§ 4, stk. 2", "A20190076629", "16", 1⟩]
def expectedExtFaults_A20190076629_0 : List ParaFault := []
theorem ext_verified_A20190076629_0 : checkExtParaRefsTo DkLaw.D.A20190076629.law extRefs_A20190076629_0 = expectedExtFaults_A20190076629_0 := by decide +kernel

def extRefs_A20190077329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190077329", "17 a", 5⟩]
def expectedExtFaults_A20190077329_0 : List ParaFault := []
theorem ext_verified_A20190077329_0 : checkExtParaRefsTo DkLaw.D.A20190077329.law extRefs_A20190077329_0 = expectedExtFaults_A20190077329_0 := by decide +kernel

def extRefs_A20230107429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230107429", "20", 0⟩]
def expectedExtFaults_A20230107429_0 : List ParaFault := []
theorem ext_verified_A20230107429_0 : checkExtParaRefsTo DkLaw.D.A20230107429.law extRefs_A20230107429_0 = expectedExtFaults_A20230107429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20250129829", "456 r", 4⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260066229_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260066229", "32 a", 0⟩, ⟨"§ 3, stk. 2", "A20260066229", "32 a", 0⟩, ⟨"§ 3, stk. 3", "A20260066229", "32 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260066229", "42", 0⟩]
def expectedExtFaults_A20260066229_0 : List ParaFault := []
theorem ext_verified_A20260066229_0 : checkExtParaRefsTo DkLaw.D.A20260066229.law extRefs_A20260066229_0 = expectedExtFaults_A20260066229_0 := by decide +kernel

def extRefs_A20260066329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260066329", "39", 3⟩]
def expectedExtFaults_A20260066329_0 : List ParaFault := []
theorem ext_verified_A20260066329_0 : checkExtParaRefsTo DkLaw.D.A20260066329.law extRefs_A20260066329_0 = expectedExtFaults_A20260066329_0 := by decide +kernel

def extRefs_A20260066929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260066929", "25", 0⟩]
def expectedExtFaults_A20260066929_0 : List ParaFault := []
theorem ext_verified_A20260066929_0 : checkExtParaRefsTo DkLaw.D.A20260066929.law extRefs_A20260066929_0 = expectedExtFaults_A20260066929_0 := by decide +kernel

end DkLaw.C.B20190028605
