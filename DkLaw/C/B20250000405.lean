import DkLaw.Basic
import DkLaw.D.A20050039530
import DkLaw.D.A20230054229
import DkLaw.D.A20240032729
import DkLaw.D.A20260011829

namespace DkLaw.C.B20250000405
open DkLaw

def extRefs_A20050039530_0 : List ExtParaRef := [⟨"§ 24, stk. 2", "A20050039530", "4", 1⟩, ⟨"§ 24, stk. 2", "A20050039530", "4", 2⟩, ⟨"§ 24, stk. 2", "A20050039530", "4", 3⟩, ⟨"§ 25, stk. 3", "A20050039530", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20050039530", "8", 3⟩, ⟨"Indledning (hjemmel)", "A20050039530", "8 a", 0⟩, ⟨"Indledning (hjemmel)", "A20050039530", "9 a", 0⟩]
def expectedExtFaults_A20050039530_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20050039530 § 8, stk. 3", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20050039530 § 8 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20050039530 § 9 a", "missing_para"⟩]
theorem ext_verified_A20050039530_0 : checkExtParaRefsTo DkLaw.D.A20050039530.law extRefs_A20050039530_0 = expectedExtFaults_A20050039530_0 := by decide +kernel

def extRefs_A20230054229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230054229", "18", 1⟩, ⟨"Indledning (hjemmel)", "A20230054229", "22", 2⟩]
def expectedExtFaults_A20230054229_0 : List ParaFault := []
theorem ext_verified_A20230054229_0 : checkExtParaRefsTo DkLaw.D.A20230054229.law extRefs_A20230054229_0 = expectedExtFaults_A20230054229_0 := by decide +kernel

def extRefs_A20240032729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240032729", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20240032729", "17", 2⟩]
def expectedExtFaults_A20240032729_0 : List ParaFault := []
theorem ext_verified_A20240032729_0 : checkExtParaRefsTo DkLaw.D.A20240032729.law extRefs_A20240032729_0 = expectedExtFaults_A20240032729_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 34", "A20260011829", "118", 14⟩, ⟨"Indledning (hjemmel)", "A20260011829", "86 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "86 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260011829", "86 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260011829", "86 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260011829", "118", 13⟩, ⟨"Indledning (hjemmel)", "A20260011829", "118", 14⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20250000405
