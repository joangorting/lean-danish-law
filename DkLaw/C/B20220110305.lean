import DkLaw.Basic
import DkLaw.D.A20210115530
import DkLaw.D.A20250033129
import DkLaw.D.A20250154129
import DkLaw.D.A20260043229
import DkLaw.D.A20260046429

namespace DkLaw.C.B20220110305
open DkLaw

def extRefs_A20210115530_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20210115530", "67", 5⟩, ⟨"Indledning (hjemmel)", "A20210115530", "68", 2⟩, ⟨"Indledning (hjemmel)", "A20210115530", "94", 2⟩, ⟨"Indledning (hjemmel)", "A20210115530", "270", 1⟩]
def expectedExtFaults_A20210115530_0 : List ParaFault := []
theorem ext_verified_A20210115530_0 : checkExtParaRefsTo DkLaw.D.A20210115530.law extRefs_A20210115530_0 = expectedExtFaults_A20210115530_0 := by decide +kernel

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 6, stk. 3", "A20250033129", "117", 1⟩, ⟨"§ 6, stk. 3", "A20250033129", "115", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20250154129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250154129", "21", 5⟩, ⟨"Indledning (hjemmel)", "A20250154129", "39", 3⟩]
def expectedExtFaults_A20250154129_0 : List ParaFault := []
theorem ext_verified_A20250154129_0 : checkExtParaRefsTo DkLaw.D.A20250154129.law extRefs_A20250154129_0 = expectedExtFaults_A20250154129_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1, stk. 5", "A20260043229", "307 a", 1⟩, ⟨"§ 2, stk. 3", "A20260043229", "308", 0⟩, ⟨"§ 2, stk. 3", "A20260043229", "310", 0⟩, ⟨"§ 3, stk. 1", "A20260043229", "124", 2⟩, ⟨"§ 3, stk. 1", "A20260043229", "126 a", 1⟩, ⟨"§ 6, stk. 3", "A20260043229", "78", 0⟩, ⟨"§ 6, stk. 3", "A20260043229", "124", 2⟩, ⟨"§ 6, stk. 3", "A20260043229", "126 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260043229", "65", 2⟩, ⟨"Indledning (hjemmel)", "A20260043229", "70", 6⟩, ⟨"Indledning (hjemmel)", "A20260043229", "71", 2⟩, ⟨"Indledning (hjemmel)", "A20260043229", "152", 2⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := [⟨"§ 1, stk. 5", "A20260043229 § 307 a", "missing_para"⟩]
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260046429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260046429", "180 g", 3⟩, ⟨"Indledning (hjemmel)", "A20260046429", "255", 0⟩]
def expectedExtFaults_A20260046429_0 : List ParaFault := []
theorem ext_verified_A20260046429_0 : checkExtParaRefsTo DkLaw.D.A20260046429.law extRefs_A20260046429_0 = expectedExtFaults_A20260046429_0 := by decide +kernel

end DkLaw.C.B20220110305
